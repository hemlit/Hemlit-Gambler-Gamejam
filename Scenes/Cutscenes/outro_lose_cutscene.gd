extends Control

@export var game_manager: GameManager

@onready var animation_player = $AnimationPlayer
@onready var dialog_box = $DialogBox
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	assert(game_manager != null, "Set game manager to restart game")
	animation_player.play("game_over_lost")

func _restart_game() -> void:
	game_manager.restart_game()
