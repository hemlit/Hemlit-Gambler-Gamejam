extends Control
class_name UIDialogBox

@onready var label: RichTextLabel = $Control/TextureRect/RichTextLabel
var tween: Tween

func set_text(text: String) -> void:
	label.visible_characters = 0
	label.text = text
	
func get_text() -> String:
	return label.text

func typewrite(time: float):
	tween = create_tween()
	label.visible_characters = 0
	tween.tween_property(label, "visible_characters", label.get_total_character_count(), time)

func stop_tween() -> void:
	if tween == null:
		return
	tween.kill()
	tween = null
	label.visible_characters = label.get_total_character_count()
