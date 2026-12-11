class_name GameManager extends Node


const GameplayScene = preload("res://Scenes/Gameplay.tscn")
# const MainMenuScene
# const PauseMenuScene


var current_game_state = GameState.PLAYING
var score: float = 0.0


enum GameState {
	STOPPED,
	PLAYING,
	PAUSED
}


func _ready() -> void:
	if current_game_state == GameState.PLAYING:
		var gameplay_scn_instance = GameplayScene.instantiate()
		gameplay_scn_instance.initialize(self)
		add_child(gameplay_scn_instance)

func request_pause() -> void:
	assert(false, "Not Implemented")


func request_unpause() -> void:
	assert(false, "Not Implemented")
	
