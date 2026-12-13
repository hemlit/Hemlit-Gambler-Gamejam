extends Node2D
class_name OperatorHand


@onready var hand_marker: Marker2D = $Hand
@export var body_marker: Marker2D


@onready var audio_player = $AudioStreamPlayer
@onready var animation_player = $AnimationPlayer
@onready var fire_ext_sound_player = $Hand/FireExtSound
@onready var fire_ext_sprite = $Hand/FireExtSprite
@onready var drop_sound_stream_player = $DropSound


@export var smoke_left: Sprite2D
@export var smoke_right: Sprite2D
const ROT_SPEED = 0.08


enum HandState {
	FREE,
	EXTINGUISHER
}


var current_hand_state = HandState.FREE


func _ready() -> void:
	set_state_free()


func _process(delta: float) -> void:
		var mouse_pos = get_global_mouse_position()
		var hand_angle = mouse_pos - body_marker.global_position
		global_rotation = hand_angle.angle() + PI / 2
		global_position = mouse_pos - hand_marker.position.rotated(global_rotation)
		fire_ext_sprite.rotation = -global_rotation * 0.77
		
		if current_hand_state == HandState.EXTINGUISHER:
			smoke_left.rotate(-ROT_SPEED)
			smoke_right.rotate(ROT_SPEED)
		
		if current_hand_state == HandState.EXTINGUISHER and Input.is_action_pressed("interact"):
			if not fire_ext_sound_player.playing:
				fire_ext_sound_player.play()
			smoke_left.modulate.a = clampf(smoke_left.modulate.a + delta, 0, 1)
			smoke_right.modulate.a = clampf(smoke_right.modulate.a + delta, 0, 1)
		else:
			if fire_ext_sound_player.playing:
				fire_ext_sound_player.stop()
			smoke_left.modulate.a = clampf(smoke_left.modulate.a - 2 * delta, 0, 1)
			smoke_right.modulate.a = clampf(smoke_right.modulate.a - 2 *delta, 0, 1)
			

func push_event_animation() -> void:
	if current_hand_state == HandState.FREE:
		audio_player.pitch_scale = randf_range(0.9, 1.1)
		audio_player.play()
		animation_player.stop(true)
		animation_player.play("hit")
	
		
func set_state_fire_ext() -> void:
	current_hand_state = HandState.EXTINGUISHER
	smoke_left.modulate.a = 0
	smoke_right.modulate.a = 0
	fire_ext_sprite.visible = true
	
	
func set_state_free() -> void:
	if current_hand_state == HandState.EXTINGUISHER:
		drop_sound_stream_player.play()
	current_hand_state = HandState.FREE
	smoke_left.modulate.a = 0
	smoke_right.modulate.a = 0
	fire_ext_sprite.visible = false


func get_state() -> HandState:
	return current_hand_state
