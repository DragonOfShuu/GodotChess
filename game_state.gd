class_name GameState
extends Node

var boardProvider: BoardProvider

@export var board: Array[ChessPiece] = []
@export var selectors: Array[CellSelectable] = []
@export var boardSize: Vector2i = Vector2i(8,8)

## 0 is player 1, 1 is player 2. (You know, 0-based indexing cause programming :thumbs_up:)
@export var playerTurn: int = 0

signal board_changed(board: Array[ChessPiece])

func _init(_boardProvider: BoardProvider) -> void:
	boardProvider = _boardProvider
	board = boardProvider.provide()
	selectors = boardProvider.provide_selectors()

func get_index_from_board(x: int, y: int) -> int:
	return ChessGameUtils.get_index_from_board(x, y, boardSize.x)
	
func get_coord_from_board(index: int) -> Vector2i:
	return ChessGameUtils.get_coord_from_board(index, boardSize.x)

func set_board(newBoard: Array[ChessPiece]):
	board = newBoard
	board_changed.emit(newBoard)
	
