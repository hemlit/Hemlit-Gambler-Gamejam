extends Label

func _process(delta: float) -> void:
	#there's different ways to display this
	#whole seconds: label.text = "%d" % ceili(Global.time_left)
	#clock time:
	#var total := ceili(Global.time_left)
	#label.text = "%02d:%02d" % [total / 60, total % 60]
	#I'm just using decimals here
	text = "%.1f" % Global.time_left
	
	
