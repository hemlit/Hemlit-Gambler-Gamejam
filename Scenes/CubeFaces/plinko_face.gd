extends Face

const fire_extinguisher_tscn = preload("res://Scenes/fire_extinguisher.tscn")

@onready var fire_ext_spawn_marker = $FireExtinguisherSpawnMarker
@export var leds: Array[Led]
var is_solved_flag = false
var fire_ext_instance = null

func is_solved() -> bool:
	return is_solved_flag
	
	
func _on_plinko_reached() -> void:
	is_solved_flag = true
	for led in leds:
		led.turn_on()
	
	
func _ready() -> void:
	spawn_fire_ext()
	for led in leds:
		led.turn_off()
	$Plinko.simulator.reached.connect(_on_plinko_reached)
	$Plinko.simulator.reached.connect(spawn_fire_ext)


func spawn_fire_ext() -> void:
	if fire_ext_instance != null:
		return
		
	fire_ext_instance = fire_extinguisher_tscn.instantiate()
	fire_ext_instance.position = fire_ext_spawn_marker.position
	fire_ext_instance.fire_extinguisher_consumed.connect(_on_fire_ext_consumed)
	add_child(fire_ext_instance)

func _on_fire_ext_consumed() -> void:
	fire_ext_instance = null
	engine_instance._on_fire_ext_consumed()

func _on_button_interacted() -> void:
	for led in leds:
		led.turn_off()
	$Plinko.simulator.simulate()
	
	is_solved_flag = false

func reset_with_level(level: int) -> void:
	for led in leds:
		led.turn_off()
	is_solved_flag = false
