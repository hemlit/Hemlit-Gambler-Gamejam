extends Node2D


@onready var hand_marker: Marker2D = $Hand
@export var body_marker: Marker2D

@onready var audio_player = $AudioStreamPlayer
@onready var animation_player = $AnimationPlayer

func _process(_delta: float) -> void:
		#if event is InputEventMouseMotion:
		var mouse_pos = get_global_mouse_position()
		var hand_angle = mouse_pos - body_marker.global_position
		global_rotation = hand_angle.angle() + PI / 2
		global_position = mouse_pos - hand_marker.position.rotated(global_rotation)
	

func push_event_animation() -> void:
	audio_player.play()
	animation_player.stop(true)
	animation_player.play("hit")
	pass
