class_name GameState
extends Node

var boardProvider: BoardProvider

@export var board: Array[ChessPiece] = []
@export var selectors: Array[CellSelectable] = []
@export var boardSize: Vector2i = Vector2i(8,8)

## 0 is player 1, 1 is player 2. (You know, 0-based indexing cause programming 👍)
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

func tile_exists_vec(tile: Vector2i):
	tile_exists(tile.x, tile.y)
	
func tile_exists(x: int, y: int) -> bool:
	return not (x > boardSize.x-1 or x < 0 or y > boardSize.y-1 or y < 0)
