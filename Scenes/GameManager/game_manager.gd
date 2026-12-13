class_name GameManager extends Node


const GameplayScene = preload("res://Scenes/Gameplay.tscn")
# const PauseMenuScene

const MAX_LEVEL = 11

var current_game_state = GameState.STOPPED
var gameplay_scn_instance: Node3D
var level: int = 0


enum GameState {
	STOPPED,
	PLAYING,
	PAUSED
}

func _ready() -> void:
	LevelManager.game_manager = self
	Global.timer_finished.connect(_on_timer_finish)
	if current_game_state == GameState.STOPPED:
		gameplay_scn_instance = GameplayScene.instantiate()
		gameplay_scn_instance.initialize(self)
		add_child(gameplay_scn_instance)

func restart_game() -> void:
	if gameplay_scn_instance != null:
		gameplay_scn_instance.queue_free()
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
	gameplay_scn_instance.spawn_timer_man_particle()
	level += 1
	print("Current level: %s" % [level])
	gameplay_scn_instance.reset_faces()
	gameplay_scn_instance.increment_music_track()
	
	if level == MAX_LEVEL:
		Global.stop_timer()
		gameplay_scn_instance.stop_game()
		current_game_state = GameState.STOPPED
		gameplay_scn_instance.fire_win_scene()
	
	
func start_game() -> void:
	current_game_state = GameState.PLAYING


func handle_fire_ext() -> void:
	gameplay_scn_instance.spawn_extinguisher_item_on_screen()
	
	
func fire_ext_picked_up() -> void:
	gameplay_scn_instance.fire_ext_picked_up()
	
func burn_trying_to_crank() -> void:
	gameplay_scn_instance.overheat_animation()
	
func play_fire_ext_pop_sound() -> void:
	gameplay_scn_instance.play_fire_ext_pop_sound()
	
func finish_forcefully() -> void:
	gameplay_scn_instance._on_time_finish()
