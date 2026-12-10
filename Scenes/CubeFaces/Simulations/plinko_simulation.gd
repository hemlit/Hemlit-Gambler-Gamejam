extends Node3D

@onready var spawner = $Spawner
const ball_tscn = preload("res://Scenes/CubeFaces/Simulations/Ball.tscn")

var ball_instance: Node

func _ready() -> void:
	simulate()

signal simulated(nodes: Dictionary)
signal reached


func simulate() -> void:
	if ball_instance != null:
		ball_instance.queue_free()
		
	var spawn_position = spawner.position
	ball_instance = ball_tscn.instantiate()
	ball_instance.position = spawn_position
	add_child(ball_instance)
	

func _physics_process(delta: float) -> void:
	simulated.emit({"Ball": ball_instance})


func _on_win_zone_body_entered(body: Node3D) -> void:
	if body == ball_instance:
		ball_instance.queue_free()
		ball_instance = null
		reached.emit()
