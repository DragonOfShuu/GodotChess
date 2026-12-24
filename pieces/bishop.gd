extends "res://pieces/chess_piece.gd"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func get_legal_moves(board: Array[ChessPiece]) -> Array[Vector2i]:
	return [Vector2i()]

func get_legal_kill_moves(board: Array[ChessPiece]) -> Array[Vector2i]:
	return [Vector2i()]
	
