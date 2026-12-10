class_name Led
extends Node3D

@onready var light = $OmniLight3D
@onready var model = $CSGSphere3D

var is_on_state = true

func turn_on() -> void:
	model.material_override.emission_enabled = true
	is_on_state = true
	
func turn_off() -> void:
	model.material_override.emission_enabled = false
	is_on_state = false

func is_on() -> bool:
	return is_on_state

func _ready() -> void:
	var mat = model.material_override.duplicate()
	model.material_override = mat
