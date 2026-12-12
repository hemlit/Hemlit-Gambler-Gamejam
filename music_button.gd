extends Control


func _on_pressed() -> void:
	Music.play()
	Music.set_track_enabled(1, true)
	Music.set_track_volume(0, -3.0)
	
