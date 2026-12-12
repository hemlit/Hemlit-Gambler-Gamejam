extends Area3D

@export var main_camera: Camera3D

var fixed_z: float

var fire_ext_being_held: bool = false

func _ready() -> void:
	fixed_z = global_position.z
	set_state_free()

func _process(_delta):
	if not fire_ext_being_held:
		return
		
	var mouse = get_viewport().get_mouse_position()
	var ray_origin = main_camera.project_ray_origin(mouse)
	var ray_direction = main_camera.project_ray_normal(mouse)
	var plane = Plane(Vector3.BACK, fixed_z)
	var pos = plane.intersects_ray(ray_origin, ray_direction)
	
	if pos:
		global_position = pos


func set_state_fire_ext() -> void:
	fire_ext_being_held = true
	set_collision_layer_value(4, true)

func set_state_free() -> void:
	fire_ext_being_held = false
	set_collision_layer_value(4, false)
