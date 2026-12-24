extends MeshInstance3D

const ROOK_MODEL = preload("res://pieces/rook.tscn")
const KNIGHT_MODEL = preload("res://pieces/knight.tscn")
const BISHOP_MODEL = preload("res://pieces/bishop.tscn")
const KING_MODEL = preload("res://pieces/king.tscn")
const QUEEN_MODEL = preload("res://pieces/queen.tscn")
const PAWN_MODEL = preload("res://pieces/pawn.tscn")

const MARGIN_PERCENT: float = 0.05
const CELL_PERCENT: float = (1 - MARGIN_PERCENT*2)/8

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("Running ready")
	setupGame()

func setupGame() -> void:
	fillRow(7, true, false)
	fillRow(6, true, true)
	fillRow(1, false, true)
	fillRow(0, false, false)
	
func fillRow(row: int, is_black: bool = true, is_pawns: bool = true) -> void:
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
	var pawns = range(8).map(func(_i): return PAWN_MODEL)
	
	var models = pawns if is_pawns else MODEL_ORDER
	
	for i in models.size():
		var model: PackedScene = models[i]
		var model_obj: ChessPiece = model.instantiate()
		model_obj.name = "%sw_%d" % [model.resource_name, i]

		model_obj.position = getCellLocation3d(i, row)
		model_obj.rotation = Vector3(0, 0 if is_black else PI, 0)
		self.add_child(model_obj)
		model_obj.set_color(is_black)

## Gets the real local location of a cell based on a 0-based index of both cells.
## x = letters, y = numbers. Meaning, A1 = (0, 0) & C4 = (2, 3)
## [param x]: A 0-based index of the letter cell
## [param y]: A 0-based index of the number cell
func getCellLocation(x: int, y: int) -> Vector2:
	var meshRef: Mesh = self.mesh
	if meshRef is not PlaneMesh:
		push_error("Mesh is not an instance of plane, and cannot be a chessboard in the current implementation.")
		return Vector2(0, 0)
	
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

func getCellLocation3d(x: int, y: int) -> Vector3:
	var loc: Vector2 = getCellLocation(x, y)
	return Vector3(loc.x, 0, loc.y)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
