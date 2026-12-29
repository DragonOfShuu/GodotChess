class_name SelectionManager
extends Node3D

@export var game_state: GameState
@export var selected_tile: Variant = null:
	set(value):
		if not game_state.tile_exists_vec(value):
			return selected_tile 
		selected_tile = value 
		return value 
@export var active_tile: Variant = null

func _init(_game_state: GameState) -> void:
	game_state = _game_state

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	InputTracker.input_device_changed.connect(input_device_changed)

func _input(event: InputEvent) -> void:
	var direction: Vector2i = Vector2i(0,0)
	if event.is_action("select_back", true):
		direction = Vector2i(0,-1)
	elif event.is_action("select_forward", true):
		direction = Vector2i(0,1)
	elif event.is_action("select_left", true):
		direction = Vector2i(-1,0)
	elif event.is_action("select_right", true):
		direction = Vector2i(1,0)
	if direction.aspect() == 0:
		return
	if selected_tile == null:
		selected_tile = Vector2i(0,0)
		return
	var potential_tile = selected_tile + direction 
	if not game_state.tile_exists_vec(potential_tile):
		return
	selected_tile = potential_tile
	
func input_device_changed(is_controller: bool):
	if is_controller and selected_tile == null:
		selected_tile = Vector2i(0,0)
	elif not is_controller:
		selected_tile = null
	
