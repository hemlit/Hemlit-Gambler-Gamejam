extends Node3D

const outro_lost_cutscene_scn = preload("res://Scenes/Cutscenes/outro_lose_scene.tscn") 
const screen_fire_ext_tscn = preload("res://Scenes/screen_fire_ext.tscn")
const outro_win_cutscene_scn = preload("res://Scenes/Cutscenes/outro_win_scene.tscn") 
const timer_bonus_man_tscn = preload("res://Scenes/Interactables/timer_bonus.tscn")


@onready var engine: EngineClass = $Engine
@onready var canvas_layer = $CanvasLayer
@export var main_camera: Camera3D

@onready var music_manager: MusicManager = $Music
@onready var fire_ext_smoke_area = $FireExtinguisherSmokeArea
@onready var fire_ext_pop_stream = $FireExtPop
@onready var burn_sound_stream = $BurnSound

var game_manager: GameManager

var operator_hand_node: Node2D
var countdown_timer: Control
var ui_control_node: Control
var current_level: int = 0
var is_rotating: bool = false

func _ready() -> void:
	operator_hand_node = canvas_layer.get_node("OperatorHand")
	ui_control_node = canvas_layer.get_node("UIControl")
	countdown_timer = ui_control_node.get_node("CountdownTimer")
	engine.initialize(game_manager)
	

func initialize(gm: GameManager) -> void:
	game_manager = gm
	Global.timer_finished.connect(_on_time_finish)

func _on_time_finish() -> void:
	disable_engine_rotation_control()
	
	var timer: Timer = Timer.new()
	timer.one_shot = true
	timer.wait_time = 3
	timer.timeout.connect(_move_and_reset)
	add_child(timer)
	timer.start()
	music_manager.stop_with_ease(2.9)
	
func _move_and_reset() -> void:
	music_manager.stop()
	music_manager.reset()
	engine.target_rotation = Vector3(0, 0, 0)
	var tween := create_tween()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(main_camera, "position:y", main_camera.position.y - 0.5, 1.0)
	var lost_instance = outro_lost_cutscene_scn.instantiate()
	lost_instance.game_manager = game_manager
	ui_control_node.add_child(lost_instance)
	

func fire_win_scene() -> void:
	#ui_control_node.get_node("CountdownTimer").queue_free()
	var timer: Timer = Timer.new()
	timer.one_shot = true
	timer.wait_time = 3
	timer.timeout.connect(transition_to_win_scene)
	add_child(timer)
	timer.start()

func transition_to_win_scene() -> void:
	var won_instance = outro_win_cutscene_scn.instantiate()
	won_instance.game_manager = game_manager
	ui_control_node.add_child(won_instance)
	


func disable_engine_rotation_control() -> void:
	engine.set_handle_rotation_from_outside(false)
	engine.match_and_fix_orientation_to(main_camera.global_position)

	
func _input(event: InputEvent) -> void:
	if operator_hand_node.get_state() == OperatorHand.HandState.EXTINGUISHER and event.is_action_pressed("drop"):
		fire_ext_droped()
		
	
	if event is InputEventMouseButton and event.is_action_pressed("interact"):
		interacted_with_environment()
		
	if game_manager.current_game_state != game_manager.GameState.PLAYING:
		return
		
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT:
		is_rotating = event.pressed
		engine.set_handle_rotation_from_outside(is_rotating)
		if not event.pressed:
			engine.match_and_fix_orientation_to(main_camera.global_position)
	
	if not (is_rotating and event is InputEventMouseMotion):
		return
	
	var mouse_movement_event = event as InputEventMouseMotion
	
	const MOVEMENT_EASE = 300.0

	var dx = mouse_movement_event.screen_relative.x
	var dy = mouse_movement_event.screen_relative.y
	engine.rotate_engine(dx / MOVEMENT_EASE, dy / MOVEMENT_EASE)
	
func stop_game() -> void:
	engine.disable_engine_interactions()
	music_manager.stop_with_ease(1)
	countdown_timer.get_node("AnimationPlayer").play("timer_go_up")

func reset_faces() -> void:
	engine.reset_faces()
	
func interacted_with_environment() -> void:
	operator_hand_node.fire_push_event_animation()

func _on_intro_cutscene_end() -> void:
	game_manager.start_game()
	Global.start_timer()
	music_manager.reset()
	music_manager.play()
	countdown_timer.get_node("AnimationPlayer").play("timer_go_down")
	engine.generate_random_backface()
	
func spawn_extinguisher_item_on_screen() -> void:
	var fire_ext = screen_fire_ext_tscn.instantiate()
	fire_ext.game_manager = game_manager
	canvas_layer.add_child(fire_ext)
	
	
func fire_ext_picked_up() -> void:
	engine.disable_engine_interactions()
	operator_hand_node.set_state_fire_ext()
	fire_ext_smoke_area.set_state_fire_ext()
	ui_control_node.activate_drop_label()
	
func fire_ext_droped() -> void:
	engine.enable_engine_interactions()
	operator_hand_node.set_state_free()
	fire_ext_smoke_area.set_state_free()
	ui_control_node.deactivate_drop_label()
	
@onready var fire_anim_player = $CanvasLayer/UIControl/FireAnim/FireAnimPlayer

func overheat_animation() -> void:
	burn_sound_stream.play()
	fire_anim_player.play("fire_spread")
	var tween = create_tween()
	tween.tween_method(RenderingServer.set_default_clear_color, Color("#061649"), Color("ad4e46ff"), 0.75)
	tween.tween_method(RenderingServer.set_default_clear_color, Color("ad4e46ff"), Color("#061649"), 0.75)
	tween.play()
	
func spawn_timer_man_particle() -> void:
	var time = LevelManager.TimerManSeconds()
	if time == 0:
		return
	var timer_man = timer_bonus_man_tscn.instantiate()
	timer_man.position = get_viewport().get_mouse_position()
	timer_man.position.y = get_viewport().get_visible_rect().size.y / 2
	timer_man.initialize(time)
	canvas_layer.add_child(timer_man)
	

func increment_music_track() -> void:
	music_manager.set_track_enabled(game_manager.level, true)
	
func play_fire_ext_pop_sound() -> void:
	fire_ext_pop_stream.play()
