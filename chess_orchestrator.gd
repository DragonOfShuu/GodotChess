extends Node

@export var actualChessboard: Chessboard

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var boardProvider = ClassicChessboardProvider.new(Vector2i(8,8))
	var game_state = GameState.new(boardProvider)
	self.add_child(game_state)
	actualChessboard.setupGame(game_state)
	var selection_manager = SelectionManager.new(game_state)
	self.add_child(selection_manager)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
