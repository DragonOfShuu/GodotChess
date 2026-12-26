class_name GameUtils
extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func get_index_from_board(x: int, y: int, boardSizeX: int) -> int:
	return y*boardSizeX + x % boardSizeX
	
func get_coord_from_board(index: int, boardSizeX: int) -> Vector2i:
	# Integer division here is intentional, as the value shall be floored.
	@warning_ignore("integer_division")
	return Vector2i(index % boardSizeX, index / boardSizeX)
