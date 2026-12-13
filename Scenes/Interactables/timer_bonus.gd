extends Node2D

@onready var label = $Label
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var audio_player: AudioStreamPlayer = $AudioStreamPlayer

var label_text: String
func initialize(s: int) -> void:
	label_text = "+%ds" % [s]
	Global.add_time(s)
	
func _ready() -> void:
	label.text = label_text
	animation_player.play("fade")
	audio_player.play()
	animation_player.animation_finished.connect(queue_free)
