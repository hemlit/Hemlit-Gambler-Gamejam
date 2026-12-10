class_name GameManager extends Node


const GameplayScene = preload("res://Scenes/Gameplay.tscn")
# const MainMenuScene
# const PauseMenuScene


var current_game_state = GameState.PLAYING


enum GameState {
	STOPPED,
	PLAYING,
	PAUSED
}


func _ready() -> void:
	
	pass
	if current_game_state == GameState.PLAYING:
		var gameplay_scn_instance = GameplayScene.instantiate()
		add_child(gameplay_scn_instance)


func _process(delta: float) -> void:
	pass
	

func _input(event: InputEvent) -> void:
	#get_viewport().set_input_as_handled()
	pass


func request_pause() -> void:
	assert(false, "Not Implemented")


func request_unpause() -> void:
	assert(false, "Not Implemented")
	
