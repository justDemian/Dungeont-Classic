extends Node2D

@onready var ground: TileMapLayer = $GroundLayer
@onready var player: Node2D = $Entities/Player_Token

var player_cell: Vector2i = Vector2i(0, 0)

func _ready() -> void:
	# Coloca al jugador exactamente en el centro de su casilla inicial
	player.position = ground.map_to_local(player_cell)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		# Convierte la posición del mouse a coordenadas locales del mapa y luego a casilla
		var mouse_pos: Vector2 = ground.get_local_mouse_position()
		var target_cell: Vector2i = ground.local_to_map(mouse_pos)
		
		# Verifica que la casilla exista (no hacer clic en el vacío)
		if ground.get_cell_source_id(target_cell) != -1:
			player_cell = target_cell
			player.position = ground.map_to_local(player_cell)
