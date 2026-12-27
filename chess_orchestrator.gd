extends Node

@export var actualChessboard: Chessboard

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var boardProvider = ClassicChessboardProvider.new(Vector2i(8,8))
	var gameState = GameState.new(boardProvider)
	self.add_child(gameState)
	actualChessboard.setupGame(gameState)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
