extends Node3D

@onready var engine = $Engine
@export var main_camera: Camera3D

var is_rotating: bool = false

var current_level: int = 0

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT:
		is_rotating = event.pressed
		engine.set_handle_rotation_from_outside(is_rotating)
		if not event.pressed:
			engine.match_and_fix_orientation_to(main_camera.global_position)
	
	if not (is_rotating and event is InputEventMouseMotion):
		return
	
	var mouse_movement_event = event as InputEventMouseMotion
	
	const MOVEMENT_EASE = 300.0

	var dx = mouse_movement_event.screen_relative.x
	var dy = mouse_movement_event.screen_relative.y
	engine.rotate_engine(dx / MOVEMENT_EASE, dy / MOVEMENT_EASE)
