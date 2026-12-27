extends Node2D

@onready var actions: Control = $Actions

var selected:bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	show_actions(false)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func show_actions(active:bool=true) -> void:
	actions.visible = active

func move_mode(active:bool = true) -> void:
	actions.visible = false

func _on_button_pressed() -> void:
	if !selected:
		selected = true
		show_actions()
	else:
		selected = false
		show_actions(false)


func _on_move_button_pressed() -> void:
	print("Enter into move_mode")
	move_mode()
