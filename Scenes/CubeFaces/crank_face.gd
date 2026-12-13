extends Face

@onready var screen_display_text = $Screen/DisplayText

const bg_color = 0x061649


func _on_crank_crank() -> void:
	var fire_collection = fire_debuf_area.get_overlapping_areas()
	if Global.DEBUG:
		print("overlaps: %s" % [fire_collection.size()])
	
	if fire_collection.size() > 3:
		engine_instance.burn_trying_to_crank()
	else:
		engine_instance.on_crank()

func is_solved() -> bool:
	return true
	

func reset_face() -> void:
	screen_display_text.text = str(LevelManager.game_manager.level)
