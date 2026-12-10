extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _on_simulator_simulated(nodes: Dictionary) -> void:
	var ball = nodes["Ball"]
	if ball != null:
		$Ball.position = ball.position
