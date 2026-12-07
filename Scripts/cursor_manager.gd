extends Node

const middle_hotspot := Vector2(32,32)

func _ready() -> void:
	
	var default := load("res://Art/Cursors/dot_small.png")
	var pointing := load("res://Art/Cursors/dot_large.png")
	
	Input.set_custom_mouse_cursor(default, Input.CURSOR_ARROW, middle_hotspot)
	Input.set_custom_mouse_cursor(pointing, Input.CURSOR_POINTING_HAND, middle_hotspot)
	
