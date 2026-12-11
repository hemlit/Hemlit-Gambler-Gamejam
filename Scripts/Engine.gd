extends Node3D
class_name EngineClass

@onready var markers = $FaceMarkers.get_children() as Array[Marker3D]
@onready var faces_collection = $Faces.get_children()

var game_manager: GameManager

var target_rotation: Vector3 = Vector3(0, 0, 0)
var is_rotating: bool = false
var current_face_orientation: FaceOrientation = FaceOrientation.FRONT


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


func initialize(gm: GameManager) -> void:
	Global.timer_finished.connect(_on_time_finish)
	game_manager = gm
	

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
	var all_solved = faces_collection.all(func(x): return x.is_solved())
	if all_solved:
		game_manager.solved_level()
	
func reset_faces() -> void:
	for face in faces_collection:
		face.reset_with_level(game_manager.level)
		
		
func _on_time_finish() -> void:
	$InteractionBlockingArea.visible = true
	

func catch_fire_by(face: FaceEnum) -> void:
	pass
	
