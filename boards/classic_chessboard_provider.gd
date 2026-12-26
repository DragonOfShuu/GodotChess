class_name ClassicChessboardProvider
extends BoardProvider

const ROOK_MODEL = preload("res://pieces/rook.tscn")
const KNIGHT_MODEL = preload("res://pieces/knight.tscn")
const BISHOP_MODEL = preload("res://pieces/bishop.tscn")
const KING_MODEL = preload("res://pieces/king.tscn")
const QUEEN_MODEL = preload("res://pieces/queen.tscn")
const PAWN_MODEL = preload("res://pieces/pawn.tscn")


func provide() -> Array[ChessPiece]:
	if boardSize.y < 4 or boardSize.x < 8:
		push_error("Board not big enough")
		return range(boardSize.x * boardSize.y).map(func(): return null)
	var board: Array[ChessPiece] = []
	board.append_array(newRow(boardSize.x, true, false))
	board.append_array(newRow(boardSize.x, true, true))
	for i in (boardSize.y-4)*boardSize.x:
		board.append(null)
	#range(boardSize.y-4).map(func():
	#	board.append_array(range(boardSize.x).map(func(): return null))
	#)
	board.append_array(newRow(boardSize.x, false, true))
	board.append_array(newRow(boardSize.x, false, false))
	return board
	
func newRow(boardX: int, is_black: bool = true, is_pawns: bool = true) -> Array[ChessPiece]:
	const MODEL_ORDER = [
		ROOK_MODEL,
		KNIGHT_MODEL,
		BISHOP_MODEL,
		KING_MODEL,
		QUEEN_MODEL,
		BISHOP_MODEL,
		KNIGHT_MODEL,
		ROOK_MODEL
	]
	var pawns = range(boardX).map(func(_i): return PAWN_MODEL)
	
	var models = pawns if is_pawns else MODEL_ORDER
	
	var row: Array[ChessPiece] = []
	for i in boardX:
		if i > models.size() - 1:
			row.append(null)
			continue
		var model: PackedScene = models[i]
		var model_obj: ChessPiece = model.instantiate()
		model_obj.name = "%sw_%d" % [model.resource_name, i]

		model_obj.set_color(is_black)
		row.append(model_obj)
	
	return row

	
