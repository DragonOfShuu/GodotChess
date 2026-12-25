class_name ClassicChessboardProvider
extends BoardProvider

const ROOK_MODEL = preload("res://pieces/rook.tscn")
const KNIGHT_MODEL = preload("res://pieces/knight.tscn")
const BISHOP_MODEL = preload("res://pieces/bishop.tscn")
const KING_MODEL = preload("res://pieces/king.tscn")
const QUEEN_MODEL = preload("res://pieces/queen.tscn")
const PAWN_MODEL = preload("res://pieces/pawn.tscn")

# Called when the node enters the scene tree for the first time.
#func _ready() -> void:
#	print("Running ready")
#	setupGame()

func provide(boardSize: Vector2i) -> Array[ChessPiece]:
	if boardSize.y < 4 or boardSize.x < 8:
		push_error("Board not big enough")
		return range(boardSize.x * boardSize.y).map(func(): return null)
	var board: Array[ChessPiece] = []
	board.append(newRow(true, false))
	board.append(newRow(true, true))
	range(boardSize.y-4).map(func():
		board.append(range(boardSize.x).map(func(): return null))
	)
	board.append(newRow(false, true))
	board.append(newRow(false, false))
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

		#model_obj.position = getCellLocation3d(i, row)
		#model_obj.rotation = Vector3(0, 0 if is_black else PI, 0)
		#self.add_child(model_obj)
		model_obj.set_color(is_black)
		row.append(model_obj)
	
	return row

	
