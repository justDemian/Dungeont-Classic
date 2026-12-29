class_name Token
extends Node2D

signal step_reached(cell: Vector2i)
signal path_finished

@export var sheet: CharacterSheet
@export var step_duration: float = 0.18

var selected: bool = false
var current_cell: Vector2i
var remaining_mobility: int = 0
var is_moving: bool = false


func _ready() -> void:
	if sheet:
		remaining_mobility = sheet.base_mobility


func snap_to_cell(cell: Vector2i, world_pos: Vector2) -> void:
	current_cell = cell
	global_position = world_pos


func play_path(cells: Array[Vector2i], world_positions: Array[Vector2]) -> void:
	if is_moving or cells.is_empty():
		return

	is_moving = true
	var tween := create_tween()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN_OUT)

	for i in range(cells.size()):
		var next_cell := cells[i]
		var next_pos := world_positions[i]
		tween.tween_property(self, "global_position", next_pos, step_duration)
		tween.tween_callback(func() -> void:
			current_cell = next_cell
			step_reached.emit(next_cell)
		)

	tween.finished.connect(func() -> void:
		is_moving = false
		path_finished.emit()
		);
