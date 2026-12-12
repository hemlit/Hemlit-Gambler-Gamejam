extends Node3D
class_name Face


@export var engine_instance: EngineClass
@export var fire_debuf_area: Area3D

func is_solved() -> bool:
	assert(false, "Subclass Responsibility")
	return false

func reset_with_level(level: int) -> void:
	assert(false, "Subclass Responsibility")
