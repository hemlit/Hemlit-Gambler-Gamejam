extends Node2D


var mouse_over_power := false
var mouse_over_crank := false


func _ready() -> void:
	Music.play()

#Scene mover
func _input(event: InputEvent) -> void:
	if mouse_over_power and event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		print("Go to gadget scene")
	elif mouse_over_crank and event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		Input.set_default_cursor_shape(Input.CURSOR_ARROW)
		get_tree().change_scene_to_file("res://Scenes/crank.tscn")

#Power Box Detection Stuff
func _on_power_box_detector_mouse_entered() -> void:
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)
	mouse_over_power = true
	
func _on_power_box_detector_mouse_exited() -> void:
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	mouse_over_power = false



#Crank Detection Stuff
func _on_crank_detector_mouse_entered() -> void:
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)
	mouse_over_crank = true


func _on_crank_detector_mouse_exited() -> void:
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)
	mouse_over_crank = false
