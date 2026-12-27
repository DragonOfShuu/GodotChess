@abstract
class_name BoardProvider

var boardSize: Vector2i
var game_state_ref: GameState

func _init(_boardSize: Vector2i) -> void:
	boardSize = _boardSize
	
@abstract func provide() -> Array[ChessPiece]
@abstract func provide_selectors() -> Array[CellSelectable]
