extends Control

@export var rotation_amount: float = 0.01
@export var duration: float = 1

func _ready() -> void:
	rotation_amount = randf_range(0.01, 0.04)
	duration = randf_range(1, 2)
	var initial_rotation := rotation
	var initial_scale := scale

	var tween := create_tween().set_loops()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN_OUT)

	tween.tween_property(self, "rotation", initial_rotation + rotation_amount, duration)
	tween.tween_property(self, "rotation", initial_rotation - rotation_amount, duration * 2.0)
	tween.tween_property(self, "rotation", initial_rotation, duration)
