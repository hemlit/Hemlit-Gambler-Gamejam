extends Node3D


var active: bool = false
const VELOCITY_EASE: float = 250

const base_rotation_x: float = -75.0
var hold_value: float = 0

signal crank

func _on_area_3d_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.is_action("interact"):
		active = true
		

func _process(delta: float) -> void:
	rotation.x = deg_to_rad(base_rotation_x + clamp(hold_value, 0, -base_rotation_x))
	
	if Input.is_action_just_released("interact"):
		active = false
		if hold_value > 50:
			crank.emit()
			print("cranked")
		hold_value = 0

	
func _unhandled_input(event: InputEvent) -> void:
	if active and event is InputEventMouseMotion:
		hold_value += event.velocity.y / VELOCITY_EASE
