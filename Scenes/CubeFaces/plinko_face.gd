extends Node3D

@export var led: Led
var is_solved_flag = true

func is_solved() -> bool:
	return is_solved_flag
	
	
func _on_plinko_reached() -> void:
	is_solved_flag = true
	led.turn_on()
	
func _ready() -> void:
	led.turn_off()
	$Plinko.simulator.reached.connect(_on_plinko_reached)

func _on_button_interacted() -> void:
	led.turn_off()
	$Plinko.simulator.simulate()
	
	is_solved_flag = false
