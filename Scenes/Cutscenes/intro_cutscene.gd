extends Control

var animation_list = [
	"Dialog_1",
	"Dialog_2",
	"Dialog_3",
	"Dialog_4",
	"Dialog_5",
	"Controls",
	"End"
]


var current_dialog_index = 0
var MAX_DIALOG_INDEX: int

var cutscene_ending = false

signal cutscene_ended

@onready var animation_player = $AnimationPlayer
@onready var dialog_box = $DialogBox
@onready var captain_rect = $Control/Captain
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	MAX_DIALOG_INDEX = animation_list.size()
	skip()

func skip() -> void:
	if cutscene_ending:
		return
		
	if current_dialog_index < MAX_DIALOG_INDEX:
		animation_player.play(animation_list[current_dialog_index])
		current_dialog_index += 1
	else:
		end_cutscene()
	
func end_cutscene() -> void:
	cutscene_ending = true
	cutscene_ended.emit()
	queue_free()


func _on_button_pressed() -> void:
	captain_bounce()
	if animation_player.is_playing():
		animation_player.stop(true)
		dialog_box.stop_tween()
	else:
		skip()
		

func captain_bounce() -> void:
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_BACK)
	tween.set_ease(Tween.EASE_OUT)
	var base_scale = captain_rect.scale
	tween.tween_property(captain_rect, "scale:y", base_scale.y * 0.8, 0.04) \
	.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.tween_property(captain_rect, "scale:y", base_scale.y, 0.08) \
	.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
