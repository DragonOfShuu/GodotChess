@abstract
class_name ChessPiece
extends Node

const BLACK_MATERIAL = preload("res://materials/MainBlackMaterial.tres")
const WHITE_MATERIAL = preload("res://materials/MainWhiteMaterial.tres")

@export var piece_is_black: bool
@export var coordinate: Vector2i

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

@abstract func get_legal_moves(board: Array[ChessPiece]) -> Array[Vector2i]
@abstract func get_legal_kill_moves(board: Array[ChessPiece]) -> Array[Vector2i]

func set_color(is_black: bool = true):
	piece_is_black = is_black
	for i in self.get_children():
		if i is MeshInstance3D:
			var mesh: MeshInstance3D = i
			mesh.set_surface_override_material(0, BLACK_MATERIAL if is_black else WHITE_MATERIAL)
			break
			
func overwrite_position(x: int, y: int):
	coordinate = Vector2i(x, y)

func to_index(x: int, y: int):
	return y*8+x;

func to_vector(index: int) -> Vector2i:
	return Vector2i(index % 8, index/8)
	
