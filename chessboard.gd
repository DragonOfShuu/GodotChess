class_name Chessboard
extends Node3D

const ROOK_MODEL = preload("res://pieces/rook.tscn")
const KNIGHT_MODEL = preload("res://pieces/knight.tscn")
const BISHOP_MODEL = preload("res://pieces/bishop.tscn")
const KING_MODEL = preload("res://pieces/king.tscn")
const QUEEN_MODEL = preload("res://pieces/queen.tscn")
const PAWN_MODEL = preload("res://pieces/pawn.tscn")

const MARGIN_PERCENT: float = 0.05
const CELL_PERCENT: float = (1 - MARGIN_PERCENT*2)/8

@export var meshInstance: MeshInstance3D

var meshRef: PlaneMesh:
	get:
		var x = meshInstance.mesh
		if x is not PlaneMesh:
			push_error("Mesh is not an instance of plane, and cannot be a chessboard in the current implementation.")
		return x

func setupGame(state: GameState) -> void:
	var board: Array[ChessPiece] = state.board
	var selectors: Array[CellSelectable] = state.selectors
	for index in board.size():
		var piece = board[index]
		var selector: CellSelectable = selectors[index]
		var loc = ChessGameUtils.get_coord_from_board(index, state.boardSize.x)
		var position_in_3d = getCellLocation3d(loc.x, loc.y)
		selector.position = position_in_3d
		selector.set_cell_size(cell_size())
		meshInstance.add_child(selector)
		
		if piece == null:
			continue

		var is_black = piece.piece_is_black
		piece.position = position_in_3d
		var yRotation = 0.0 if is_black else PI
		piece.rotation = Vector3(0, yRotation, 0)
		meshInstance.add_child(piece)
		piece.set_color(is_black)

## Gets the real local location of a cell based on a 0-based index of both cells.
## x = letters, y = numbers. Meaning, A1 = (0, 0) & C4 = (2, 3)
## [param x]: A 0-based index of the letter cell
## [param y]: A 0-based index of the number cell
func getCellLocation(x: int, y: int) -> Vector2:
	var planeMesh: PlaneMesh = meshRef
	var meshSizeX = planeMesh.size.x
	var meshSizeZ = planeMesh.size.y
	var meshOffsetX = meshSizeX / 2
	var meshOffsetZ = meshSizeZ / 2
	var marginSizeX = MARGIN_PERCENT*meshSizeX
	var marginSizeZ = MARGIN_PERCENT*meshSizeZ
	var cellSizeX = CELL_PERCENT*meshSizeX
	var cellSizeZ = CELL_PERCENT*meshSizeZ
	
	var a1X = -meshOffsetX + marginSizeX + (cellSizeX/2)
	var a1Z = meshOffsetZ - marginSizeZ - (cellSizeZ/2)
	
	return Vector2(a1X + x*cellSizeX, a1Z - y*cellSizeZ)

func cell_size() -> Vector2:
	var planeMesh: PlaneMesh = meshRef
	var meshSizeX = planeMesh.size.x
	var meshSizeZ = planeMesh.size.y
	var cellSizeX = CELL_PERCENT*meshSizeX
	var cellSizeZ = CELL_PERCENT*meshSizeZ
	return Vector2(cellSizeX, cellSizeZ)

func getCellLocation3d(x: int, y: int) -> Vector3:
	var loc: Vector2 = getCellLocation(x, y)
	return Vector3(loc.x, 0, loc.y)
