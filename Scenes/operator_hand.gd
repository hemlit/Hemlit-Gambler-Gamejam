extends Node2D

@onready var actual_hand = $HandGroup

func fire_push_event_animation() -> void:
	actual_hand.push_event_animation()

func set_state_fire_ext() -> void:
	actual_hand.set_state_fire_ext()

func set_state_free() -> void:
	actual_hand.set_state_free()

func get_state() -> OperatorHand.HandState:
	return actual_hand.get_state()
