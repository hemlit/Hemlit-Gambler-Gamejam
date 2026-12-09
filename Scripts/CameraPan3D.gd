extends Node3D

@export var drift_offset := Vector2(0.35, 0.2) # h_offset and v_offset at screen edges
@export var smooth := 6.0 # bigger number means faster moving and smaller numbers means drifting?


@onready var cam: Camera3D = _get_camera()
@onready var base_h := cam.h_offset if cam else 0.0
@onready var base_v := cam.v_offset if cam else 0.0

func _ready() -> void:
	if cam == null:
		cam = Camera3D.new()
		cam.current = true
		add_child(cam)
		base_h = cam.h_offset
		base_v = cam.v_offset

func _process(delta: float) -> void:
	if cam == null:
		return

	var size := get_viewport().get_visible_rect().size
	if size.x <= 0.0 or size.y <= 0.0:
		return

	var mouse := get_viewport().get_mouse_position()
	var factor := Vector2(
		clampf((mouse.x / size.x) * 2.0 - 1.0, -1.0, 1.0),
		clampf((mouse.y / size.y) * 2.0 - 1.0, -1.0, 1.0)
	)

	var weight := 1.0 - exp(-smooth * delta)
	# Inverts Y so moving mouse down shifts camera down
	cam.h_offset = lerpf(cam.h_offset, base_h + factor.x * drift_offset.x, weight)
	cam.v_offset = lerpf(cam.v_offset, base_v - factor.y * drift_offset.y, weight)


func _get_camera() -> Camera3D:
	if get_parent() is Camera3D:
		return get_parent() as Camera3D
	return get_viewport().get_camera_3d()
