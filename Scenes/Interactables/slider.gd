extends Node3D

@export var max_x_offset: float = 5
@onready var position_marker: Marker3D = $SliderPositionMarker

signal knob_recalculated(value: float)

var active: bool = false
const VELOCITY_EASE: float = 5000


func _process(delta: float) -> void:
	if Input.is_action_just_released("interact"):
		active = false


func _on_knob_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.is_action("interact"):
		active = true
	
	
func _unhandled_input(event: InputEvent) -> void:
	if active and event is InputEventMouseMotion and Input.is_action_pressed("interact"):
		print(event.velocity.x)
		position_marker.position.x += event.velocity.x / VELOCITY_EASE
		position_marker.position.x = clampf(position_marker.position.x, -max_x_offset/2, max_x_offset/2)
		knob_recalculated.emit((position_marker.position.x + max_x_offset / 2) / max_x_offset)
