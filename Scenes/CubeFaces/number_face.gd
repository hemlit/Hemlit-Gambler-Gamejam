extends Face

@export var leds: Array[Led]


func is_solved() -> bool:
	assert(false, "Subclass Responsibility")
	return false

func reset_with_level(level: int) -> void:
	assert(false, "Subclass Responsibility")
