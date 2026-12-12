extends Label

func _process(_delta: float) -> void:
	text = format_time()
	
	
func format_time() -> String:
	var time = Global.time_left
	var minutes = int(time) / 60
	var seconds = int(time) % 60
	var centiseconds = int((time - int(time)) * 100)
	return "%02d:%02d.%02d" % [minutes, seconds, centiseconds]
