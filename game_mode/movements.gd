extends RefCounted

var move_capabilities = []
var kill_move_capabilities = []

## Get all possible moves of the currently selected piece
## Returns: An array of arrays, where the first array are normal 
## moves, and the second array are kill moves.
func get_all_moves(start: Vector2i, game_state: GameState):
	pass

static func _horizontal_movement(start: Vector2i, game_state: GameState, max_distance=-1):
	return _iterable_direction(start, [Vector2i(1,0),Vector2i(-1,0)], game_state, max_distance)

static func _vertical_movement(start: Vector2i, game_state: GameState, max_distance=-1):
	return _iterable_direction(start, [Vector2i(0,1),Vector2i(0,-1)], game_state,max_distance)

static func _diagonal_movement(start: Vector2i, game_state: GameState, max_distance: int = -1):
	return _iterable_direction(start, [Vector2i(-1,1),Vector2i(1,-1),Vector2i(-1,-1),Vector2i(1,1)],game_state,max_distance)

static func _iterable_direction(start: Vector2i, directions: Array[Vector2i], game_state: GameState, max_distance: int = -1):
	var move_locations: Array[Vector2i] = []
	var kill_locations: Array[Vector2i] = []
	for i in directions:
		var buffer_location = start + i
		var distance = 1 
		while game_state.tile_exists_vec(buffer_location) and (distance <= max_distance if max_distance == -1 else true):
			distance+=1
			var piece = game_state.get_piece_at_vec(buffer_location)
			if piece == null:
				move_locations.append(buffer_location)
				continue
			kill_locations.append(buffer_location)
			break
	return [
		move_locations,
		kill_locations
	]
	
