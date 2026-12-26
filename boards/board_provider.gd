@abstract
class_name BoardProvider

var boardSize: Vector2i

func _init(_boardSize: Vector2i) -> void:
	boardSize = _boardSize
	
@abstract func provide() -> Array[ChessPiece]
