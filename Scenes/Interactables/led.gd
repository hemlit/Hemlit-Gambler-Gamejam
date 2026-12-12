class_name Led
extends Node3D

@onready var model = $CSGSphere3D
@onready var sound_scape = $AudioStreamPlayer3D

var is_on_state = true

func turn_on() -> void:
	if not is_on_state:
		play_sound()
	model.material_override.emission_enabled = true
	is_on_state = true
	
func turn_off() -> void:
	if is_on_state:
		play_sound()
	model.material_override.emission_enabled = false
	is_on_state = false

func is_on() -> bool:
	return is_on_state

func _ready() -> void:
	var mat = model.material_override.duplicate()
	model.material_override = mat

func play_sound() -> void:
	sound_scape.pitch_scale = randf_range(0.97, 1.03)
	sound_scape.play()
