class_name GameState
extends Node

@export var board: Array[ChessPiece] = []
@export var boardSize: Vector2i = Vector2i(8,8)

## 0 is player 1, 1 is player 2. (You know, 0-based indexing cause programming :thumbs_up:)
@export var playerTurn: int = 0

@export var actualBoard: 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func get_index_from_board(x: int, y: int) -> int:
	return ChessGameUtils.get_index_from_board(x, y, boardSize.x)
	
func get_coord_from_board(index: int) -> Vector2i:
	return ChessGameUtils.get_coord_from_board(index, boardSize.x)
