extends Face

@export var leds: Array[Led]
var is_solved_flag = false

func is_solved() -> bool:
	return is_solved_flag
	
	
func _on_plinko_reached() -> void:
	is_solved_flag = true
	for led in leds:
		led.turn_on()
	
func _ready() -> void:
	for led in leds:
		led.turn_off()
	$Plinko.simulator.reached.connect(_on_plinko_reached)

func _on_button_interacted() -> void:
	for led in leds:
		led.turn_off()
	$Plinko.simulator.simulate()
	
	is_solved_flag = false

func reset_with_level(level: int) -> void:
	for led in leds:
		led.turn_off()
	is_solved_flag = false
