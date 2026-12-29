@abstract
class_name GameMode

## Simply move [param piece] from [param from] to [param to] using the [param game_state].
## This will also check if it can move in the first place, and results in false if not possible.
@abstract func move_piece(piece: ChessPiece, from: Vector2i, to: Vector2i, game_state: GameState) -> bool
## Returns all possible moves by [param piece], determined by the current [param game_state].
## This does not include killing moves.
@abstract func get_moves(piece: ChessPiece, game_state: GameState) -> Array[Vector2i]
## Returns all possible moves by [param piece], using the current [param game_state].
## This does not include normal movement moves.
@abstract func get_kill_moves(piece: ChessPiece, game_state: GameState) -> Array[Vector2i]
