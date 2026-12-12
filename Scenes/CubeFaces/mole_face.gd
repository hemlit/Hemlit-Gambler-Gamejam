extends Face

var mole_tscn = preload("res://Scenes/Mole.tscn")

@export var leds: Array[Led]
@onready var holes_node = $Holes
@onready var base_screen: MeshInstance3D = $BaseScreen
@onready var danger_screen: MeshInstance3D = $DangerScreen
@onready var hand = $Hand
var hand_is_inside: bool = false
var holes_collection: Array[Hole] = []

var current_size: float = 0
var general_screen_size: float

var hand_mole_kill_increment
var spawn_timer: Timer

func _ready() -> void:
	general_screen_size = base_screen.mesh.size.x
	for child in holes_node.get_children():
		if child is Hole:
			holes_collection.append(child)
	
	spawn_timer = Timer.new()
	spawn_timer.one_shot = true
	spawn_timer.timeout.connect(_on_spawn_timer_timeout)
	add_child(spawn_timer)
	_schedule_next_spawn()
	
	reset_face()

func _physics_process(delta: float) -> void:
	if hand.position.x > base_screen.position.x  -general_screen_size/2 + hand.mesh.size.x * 1.2:
		hand.position.x -= delta * LevelManager.MoleFaceHandVelocity()
		
func is_solved() -> bool:
	return hand_is_inside

func set_danger_area_size_and_position(size: float) -> void:
	current_size = size
	var base_pos_x = base_screen.position.x
	var base_size_x = base_screen.mesh.size.x
	danger_screen.mesh.size.x = size
	danger_screen.position.x = base_pos_x + (base_size_x - size) / 2
	var collision_shape = danger_screen.get_child(0).get_node("CollisionShape3D") as CollisionShape3D
	collision_shape.shape.size.x = size
	
func reset_face() -> void:
	reset_with_level(-1)
	
func reset_with_level(UNUSED: int) -> void:
	for led in leds:
		led.turn_off()
		
	set_danger_area_size_and_position(LevelManager.DangerScreenSize())
	hand_mole_kill_increment = LevelManager.MoleKillIncrement()
	hand.position.x = base_screen.position.x - general_screen_size * 0.3
	hand_is_inside = false

func _schedule_next_spawn():
	spawn_timer.wait_time = LevelManager.MoleSpawnTimer()
	spawn_timer.start()
	
func _on_spawn_timer_timeout():
	try_spawn(LevelManager.MoleSpawnQuantity())
	_schedule_next_spawn()

func try_spawn(quantity: int) -> void:
	var holes_that_can_spawn = holes_collection.filter(func(h: Hole): return h.enabled)
	
	holes_that_can_spawn.shuffle()
	while quantity > 0 and not holes_that_can_spawn.is_empty():
		quantity = quantity - 1
		var hole: Hole = holes_that_can_spawn.pop_back()
		var mole_instance = mole_tscn.instantiate()
		mole_instance.initialize(LevelManager.MoleTimeoutTime())
		mole_instance.killed.connect(_on_mole_kill)
		add_child(mole_instance)
		mole_instance.position = hole.position
		
	
func _on_mole_kill() -> void:
	var far_position = base_screen.position.x + base_screen.mesh.size.x / 2 - hand.mesh.size.x * 1.2
	if hand.position.x + hand_mole_kill_increment < far_position:
		hand.position.x += hand_mole_kill_increment
	else:
		hand.position.x = far_position
	
func _on_area_3d_area_entered(area: Area3D) -> void:
	if area.name == "HandArea":
		hand_is_inside = true
		for led in leds:
			led.turn_on()


func _on_area_3d_area_exited(area: Area3D) -> void:
	if area.name == "HandArea":
		hand_is_inside = false
		for led in leds:
			led.turn_off()
