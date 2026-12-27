@tool
class_name CellSelectableIndicator
extends Node3D

enum IndicatorColor {
	GREEN,
	RED
}

@export var mesh_ref: MeshInstance3D
@export var dome_green: Material
@export var dome_red: Material
@export var outer_ring_green: Material
@export var outer_ring_red: Material

func set_visibility(_visible: bool):
	if not _visible:
		mesh_ref.hide()
	else:
		mesh_ref.show()
	
func set_color(color: IndicatorColor):
	if color == IndicatorColor.RED:
		mesh_ref.set_surface_override_material(0, dome_red)
		mesh_ref.set_surface_override_material(1, outer_ring_red)
	elif color == IndicatorColor.GREEN:
		mesh_ref.set_surface_override_material(0, dome_green)
		mesh_ref.set_surface_override_material(1, outer_ring_green)
