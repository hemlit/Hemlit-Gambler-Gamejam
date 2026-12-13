extends Node3D
class_name EngineClass

const MARKERS_SIZE: int = 6
@onready var markers = $FaceMarkers.get_children() as Array[Marker3D]
@onready var faces_collection = $Faces.get_children()
@onready var fire_spawner_collection = $FireSpawner
@onready var crank_sound_stream = $Faces/CrankFace/CrankSoundStream
@onready var easter_egg_sprite = $Backface/EasterEggSprite


@export var easter_egg_textures: Array[Texture2D]

const fire_tscn = preload("res://Scenes/Interactables/fire.tscn")

var game_manager: GameManager

var target_rotation: Vector3 = Vector3(0, 0, 0)
var is_rotating: bool = false
var current_face_orientation: FaceOrientation = FaceOrientation.FRONT
var reset_interactions = 0
var fire_spawn_timer: Timer

enum FaceOrientation {
	FRONT,
	BACK,
	RIGHT,
	LEFT,
	TOP,
	BOTTOM
}

enum FaceEnum {
	PLINKO,
	POWER,
	CRANK,
	WACK
}


var orientation_mappings = {
	"FrontFace": FaceOrientation.FRONT,
	"BackFace": FaceOrientation.BACK,
	"RightFace": FaceOrientation.RIGHT,
	"LeftFace": FaceOrientation.LEFT,
	"TopFace": FaceOrientation.TOP,
	"BottomFace": FaceOrientation.BOTTOM
}


var fire_collection_on_face: Dictionary = {
	FaceOrientation.FRONT: [],
	FaceOrientation.BACK: [],
	FaceOrientation.RIGHT: [],
	FaceOrientation.LEFT: [],
	FaceOrientation.TOP: [],
	FaceOrientation.BOTTOM: [],
}

func initialize(gm: GameManager) -> void:
	Global.timer_finished.connect(_on_time_finish)
	game_manager = gm
	
func _ready() -> void:
	fire_spawn_timer = Timer.new()
	fire_spawn_timer.one_shot = true
	fire_spawn_timer.timeout.connect(_on_fire_scheduler_time_out)
	add_child(fire_spawn_timer)
	_schedule_next_fire_spawn()

func _on_fire_scheduler_time_out() -> void:
	if Global.running:
		spawn_fire(LevelManager.FireQuantity())
	_schedule_next_fire_spawn()
	
func _schedule_next_fire_spawn() -> void:
	fire_spawn_timer.start(LevelManager.FireScheduleInterval())
	
func _process(delta: float) -> void:
	if is_rotating:
		return
	# Not that much idea how Quaternions work yet I just derived this from YT and it works (based on the FaceMarkers)
	var current_rotation = Quaternion(transform.basis)
	transform.basis = Basis(current_rotation.slerp(Quaternion.from_euler(target_rotation), delta * 5.0))


func match_and_fix_orientation_to(point_in_space: Vector3) -> void:
	var closest_marker: Marker3D = markers[0]
	var closest_distance: float = point_in_space.distance_to(closest_marker.global_position)
	for marker in markers:
		var marker_distance = point_in_space.distance_to(marker.global_position)
		if marker_distance < closest_distance:
			closest_distance = marker_distance
			closest_marker = marker
			
			
	target_rotation = closest_marker.rotation
	current_face_orientation = orientation_mappings[closest_marker.name]


func set_handle_rotation_from_outside(value: bool) -> void:
	is_rotating = value


func rotate_engine(h: float, v: float) -> void:
	rotate_x(v)
	rotate_y(h)
	
func on_crank() -> void:
	if Global.DEBUG:
		game_manager.solved_level()
		crank_sound_stream.pitch_scale = randf_range(0.9, 1.1)
		crank_sound_stream.play()
		
		return
	
	var all_solved = faces_collection.all(func(x): return x.is_solved())
	if all_solved:
		crank_sound_stream.play()
		game_manager.solved_level()
	
func reset_faces() -> void:
	for face in faces_collection:
		face.reset_face()
		
		
func _on_time_finish() -> void:
	disable_engine_interactions()


func disable_engine_interactions() -> void:
	$InteractionBlockingArea.visible = true

func enable_engine_interactions() -> void:
	$InteractionBlockingArea.visible = false

func catch_fire_by(_face: FaceEnum) -> void:
	pass
	
	
func _on_fire_ext_consumed() -> void:
	game_manager.handle_fire_ext()
	
	
func spawn_fire(count: int) -> void:
	var marker_index = randi() % MARKERS_SIZE
	var marker = markers[marker_index]
	
	for k in range(count):
		var fire_instance = fire_tscn.instantiate()
		var dw = randf_range(-0.5, 0.5)
		var dh = randf_range(-0.5, 0.5)
		var surf_vector = marker.position * 0.63
		if marker.position.x != 0.0:
			fire_instance.position = surf_vector + Vector3(0, dw, dh)
		if marker.position.y != 0.0:
			fire_instance.position = surf_vector + Vector3(dw, 0, dh)
		if marker.position.z != 0.0:
			fire_instance.position = surf_vector + Vector3(dw, dh, 0)
		fire_spawner_collection.add_child(fire_instance)


func burn_trying_to_crank() -> void:
	game_manager.burn_trying_to_crank()
	
	

func _on_reset_button_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	set_handle_rotation_from_outside(false)
	if event.is_action_pressed("interact"):
		reset_interactions += 1
		if reset_interactions == 10:
			Global.time_left = 0.1
			
		

func generate_random_backface() -> void:
	easter_egg_sprite.texture = easter_egg_textures.pick_random()
