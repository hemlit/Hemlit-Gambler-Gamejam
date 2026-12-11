extends Node3D

@export var drift_offset := Vector2(0.35, 0.2) # h_offset and v_offset at screen edges
@export var smooth := 6.0 # bigger number means faster moving and smaller numbers means drifting?


@onready var cam: Camera3D
@onready var base_h := cam.h_offset if cam else 0.0
@onready var base_v := cam.v_offset if cam else 0.0

var disable_range_percentage: float = 0.8 

func _ready() -> void:
	assert (get_parent() is Camera3D, "Component should be inside Camera3D node")
	cam = get_parent()
	
func _process(delta: float) -> void:
	var size := get_viewport().get_visible_rect().size
	var mouse := get_viewport().get_mouse_position()
	
	var factor := Vector2(
		clampf((mouse.x / size.x) * 2.0 - 1.0, -1.0, 1.0),
		clampf((mouse.y / size.y) * 2.0 - 1.0, -1.0, 1.0)
	)
	
	if abs(factor.x) < 0.8 and abs(factor.y) < 0.8:
		factor = Vector2.ZERO

	var weight := 1.0 - exp(-smooth * delta)
	# Inverts Y so moving mouse down shifts camera down
	cam.h_offset = lerpf(cam.h_offset, base_h + factor.x * drift_offset.x, weight)
	cam.v_offset = lerpf(cam.v_offset, base_v - factor.y * drift_offset.y, weight)
