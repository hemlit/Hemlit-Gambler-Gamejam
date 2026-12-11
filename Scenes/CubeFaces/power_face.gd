extends Face


@onready var hand: Node3D = $Hand
@onready var screen: MeshInstance3D = $Screen
@onready var marker_screen: MeshInstance3D = $Marker

@export var leds: Array[Led]

enum HandDirection { 
	RIGHT = 1,
	LEFT = -1
}

var is_solved_flag = false
var hand_is_inside = false

var coordinated_seconds: float = 0

var hand_direction: HandDirection = HandDirection.RIGHT
var screen_size: float
const SCREEN_PADDING: float = 0.1

var marker_direction: HandDirection = HandDirection.RIGHT
var marker_velocity: float = 0.6
var marker_size: float

const MARKER_MAX_VELOCITY = 1.1
const HAND_MAX_VELOCITY = 1.7
const MINIMUM_COORD_SECONDS = 2
var hand_velocity: float = 0.5


func set_marker_size(size: float) -> void:
	marker_size = size
	marker_screen.mesh.size.x = size
	var collision_shape = marker_screen.get_child(0).get_node("CollisionShape3D") as CollisionShape3D
	collision_shape.shape.size.x = size

func _ready() -> void:
	for led in leds:
		led.turn_off()
	screen_size = screen.mesh.get_aabb().size.x
	marker_size = 1.2
	set_marker_size(marker_size)
	marker_screen.position.x = 0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if coordinated_seconds > MINIMUM_COORD_SECONDS:
		is_solved_flag = true
		for led in leds:
			led.turn_on()
	else:
		is_solved_flag = false
		for led in leds:
			led.turn_off()
		
	if hand_is_inside:
		coordinated_seconds += delta
	
	hand.position.x += delta * hand_velocity * hand_direction
	if abs(hand.position.x) >= (screen_size / 2 - SCREEN_PADDING):
		hand_direction = opposite_direction(hand_direction)
	
	marker_screen.position.x += delta * marker_velocity * marker_direction
	if abs(marker_screen.position.x) >= (screen_size - marker_size) / 2:
		marker_direction = opposite_direction(marker_direction)
		if coordinated_seconds > MINIMUM_COORD_SECONDS:
			hand_direction = marker_direction
	

func opposite_direction(direction: HandDirection) -> HandDirection:
	match direction:
		HandDirection.RIGHT:
			return HandDirection.LEFT
		_:
			return HandDirection.RIGHT
			

func _on_slider_knob_recalculated(value: float) -> void:
	hand_velocity = HAND_MAX_VELOCITY * value


func is_solved() -> bool:
	return is_solved_flag


func _on_area_3d_area_entered(area: Area3D) -> void:
	if area.name == "HandArea":
		hand_is_inside = true


func _on_area_3d_area_exited(area: Area3D) -> void:
	if area.name == "HandArea":
		reset_counter()

func reset_counter() -> void:
	coordinated_seconds = 0
	hand_is_inside = false

func reset_with_level(level: int) -> void:
	var new_size = randf_range(0.8, 1.2)
	var new_velocity = randf_range(0.2, MARKER_MAX_VELOCITY - 0.5)
	if level > 3:
		new_size = randf_range(0.6, 0.8)
	if level > 5:
		new_size = randf_range(0.2, 0.5)
		new_velocity = randf_range(0.5, MARKER_MAX_VELOCITY)
	
	marker_velocity = new_velocity
	set_marker_size(new_size)
	marker_screen.position.x = 0
	marker_direction = opposite_direction(marker_direction)
	reset_counter()
		
