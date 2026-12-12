extends Control


func _on_mute_track_1_pressed() -> void:
	Music.set_track_volume(0, -300.0)
	



func _on_unmute_track_1_pressed() -> void:
	Music.set_track_volume(0, 3.0)


func _on_mute_track_2_pressed() -> void:
	Music.set_track_volume(1, -300.0)


func _on_unmute_track_2_pressed() -> void:
	Music.set_track_volume(1, 3.0)
