@tool
class_name CellSelectable
extends Node3D

signal clicked_on(coordinate: Vector2i, camera: Node)

enum SelectionState {
	NONE, ## No Selection; Practically invisible
	SELECTED, ## Selected; a green glow most likely
	MOVE_FROM_OCCURRED,
	MOVE_TO_OCCURRED
}

const TRANSPARENT_MAT: Material = preload("res://materials/selector_indicators/invisible_glass.tres")
const SELECTED_MAT: Material = preload("res://materials/selector_indicators/selected_cell.tres")
const MOVED_FROM_MAT: Material = preload("res://materials/selector_indicators/moved_from_cell.tres")
const MOVED_TO_MAT: Material = preload("res://materials/selector_indicators/moved_to_cell.tres")

@export var selection_mesh: MeshInstance3D
@export var collision_shape: CollisionShape3D
@export var moveable_to_indicator: CellSelectableIndicator
@export var cell_size: Vector2 = Vector2(1, 1):
	set(value):
		if not is_node_ready():
			await ready
		var actual_mesh: BoxMesh = selection_mesh.mesh
		actual_mesh.size = Vector3(value.x, actual_mesh.size.y, value.y)
		var actual_collision: BoxShape3D = collision_shape.shape
		actual_collision.size = Vector3(value.x, actual_collision.size.y, value.y)
		cell_size = value
@export var can_be_moved_to: bool = false:
	set(value):
		if not is_node_ready():
			await ready
		moveable_to_indicator.set_visibility(value)
		can_be_moved_to = value
@export var color: CellSelectableIndicator.IndicatorColor = CellSelectableIndicator.IndicatorColor.GREEN:
	set(value):
		if not is_node_ready():
			await ready
		moveable_to_indicator.set_color(value)
		color = value
@export var coordinate: Vector2i
@export var selection_state: SelectionState = SelectionState.NONE:
	set(value):
		if not is_node_ready():
			await ready
		var the_mesh: Mesh = selection_mesh.mesh
		if value == SelectionState.NONE:
			the_mesh.surface_set_material(0, TRANSPARENT_MAT)
		elif value == SelectionState.SELECTED:
			the_mesh.surface_set_material(0, SELECTED_MAT)
		elif value == SelectionState.MOVE_FROM_OCCURRED:
			the_mesh.surface_set_material(0, MOVED_FROM_MAT)
		elif value == SelectionState.MOVE_TO_OCCURRED:
			the_mesh.surface_set_material(0, MOVED_TO_MAT)
		
		selection_state = value

func set_coordinate(_coordinate: Vector2i):
	coordinate = _coordinate

func set_cell_size(_cell_size: Vector2i):
	cell_size = _cell_size

@warning_ignore("unused_parameter")
func _on_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if event.is_action_released("select_cell", true):
		print("Clicked on tile %v" % coordinate)
		selection_state = SelectionState.SELECTED
		clicked_on.emit(coordinate, camera)
		get_viewport().set_input_as_handled()
