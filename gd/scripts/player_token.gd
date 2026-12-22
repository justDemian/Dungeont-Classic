extends Node2D

@onready var actions: Control = $Actions

var selected:bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func show_actions(active:bool=true) -> void:
	actions.visible = active

func _on_button_pressed() -> void:
	if !selected:
		selected = true
		show_actions()
	else:
		selected = false
		show_actions(false)
