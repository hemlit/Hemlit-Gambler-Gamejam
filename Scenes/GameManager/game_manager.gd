class_name GameManager extends Node


const GameplayScene = preload("res://Scenes/Gameplay.tscn")
# const MainMenuScene
# const PauseMenuScene


var current_game_state = GameState.PLAYING
var gameplay_scn_instance: Node3D
var level: int = 0


enum GameState {
	STOPPED,
	PLAYING,
	PAUSED
}


func _ready() -> void:
	Global.timer_finished.connect(_on_timer_finish)
	if current_game_state == GameState.PLAYING:
		gameplay_scn_instance = GameplayScene.instantiate()
		gameplay_scn_instance.initialize(self)
		add_child(gameplay_scn_instance)

func request_pause() -> void:
	assert(false, "Not Implemented")


func request_unpause() -> void:
	assert(false, "Not Implemented")
	
	
func _on_timer_finish() -> void:
	current_game_state = GameState.STOPPED
	

func register_crank_signal(sig: Signal) -> void:
	sig.connect(_on_crank)
	
func _on_crank() -> void:
	if current_game_state == GameState.PLAYING:
		print("GM crank")
	
func solved_level() -> void:
	level += 1
	print(level)
	gameplay_scn_instance.reset_faces()
	
