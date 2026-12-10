extends Node3D


@onready var hand: Node3D = $Hand
@onready var screen: MeshInstance3D = $Screen

enum HandDirection { 
	RIGHT = 1,
	LEFT = -1
}

var hand_direction: HandDirection = HandDirection.RIGHT
var screen_size: float
const SCREEN_PADDING: float = 0.1

const HAND_MAX_VELOCITY = 2.0
var hand_velocity: float = 0.5


func _ready() -> void:
	screen_size = screen.mesh.get_aabb().size.x


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	hand.position.x += delta * hand_velocity * hand_direction
	if abs(hand.position.x) >= (screen_size / 2 - SCREEN_PADDING):
		hand_direction = opposite_direction(hand_direction)

func opposite_direction(direction: HandDirection) -> HandDirection:
	match direction:
		HandDirection.RIGHT:
			return HandDirection.LEFT
		_:
			return HandDirection.RIGHT
			

func _on_slider_knob_recalculated(value: float) -> void:
	hand_velocity = HAND_MAX_VELOCITY * value
