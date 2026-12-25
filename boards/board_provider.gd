@abstract
class_name BoardProvider
extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

@abstract func provide(boardSize: Vector2i) -> Array[ChessPiece]
