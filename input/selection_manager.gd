extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	InputTracker.input_device_changed.connect(input_device_changed)

func input_device_changed(is_controller: bool):
	pass
	
