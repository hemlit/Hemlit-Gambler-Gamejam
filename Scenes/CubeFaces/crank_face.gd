extends Face

@onready var screen_display_text = $Screen/DisplayText

func _on_crank_crank() -> void:
	engine_instance.on_crank()
	

func is_solved() -> bool:
	return true


func reset_with_level(level: int) -> void:
	screen_display_text.text = str(level)
