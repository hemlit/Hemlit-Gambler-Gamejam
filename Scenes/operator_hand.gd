extends Node2D

@onready var actual_hand = $HandGroup

func fire_push_event_animation() -> void:
	actual_hand.push_event_animation()
