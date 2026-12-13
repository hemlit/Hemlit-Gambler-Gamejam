extends Node3D


var active: bool = false
const VELOCITY_EASE: float = 250

const base_rotation_x: float = -75.0
var hold_value: float = 0

@onready var audio_player = $AudioStreamPlayer

signal crank

func _on_area_3d_input_event(_camera: Node, event: InputEvent, _event_position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
	if event is InputEventMouseButton and event.is_action("interact"):
		active = true
		

func _process(_delta: float) -> void:
	rotation.x = deg_to_rad(base_rotation_x + clamp(hold_value, 0, -base_rotation_x))
	
	if Input.is_action_just_released("interact"):
		active = false
		if hold_value > 50:
			crank.emit()
			audio_player.play()
			
		hold_value = 0

	
func _unhandled_input(event: InputEvent) -> void:
	if active and event is InputEventMouseMotion:
		hold_value += event.velocity.y / VELOCITY_EASE
