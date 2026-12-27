extends Node


signal input_device_changed(is_controller: bool)

const STICK_DEADZONE: float = 0.3
const MOUSE_DEADZONE: float = 1.0

var using_controller: bool = false:
	set(value):
		if using_controller == value: return value
		using_controller = value 
		input_device_changed.emit(value)

func _ready() -> void:
	using_controller = Input.get_connected_joypads().size() > 0
	
func _input(event: InputEvent) -> void:
	var value = is_event_controller(event)
	if value == null: return 
	using_controller = value

func is_event_controller(event: InputEvent) -> Variant:
	# Controller
	if event is InputEventJoypadButton:
		return true
	elif event is InputEventJoypadMotion and abs(event.axis_value) > STICK_DEADZONE:
		return true
	
	# Keyboard & Mouse
	if event is InputEventKey or event is InputEventMouseButton:
		return false
	elif event is InputEventMouseMotion and event.relative.length() > MOUSE_DEADZONE:
		return false
	
	return null
 
