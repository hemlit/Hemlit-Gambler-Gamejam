extends Node3D


signal killed

var timer: Timer

@onready var animation_player = $AnimationPlayer


func initialize(timeout: float) -> void:
	timer = Timer.new()
	timer.wait_time = timeout
	timer.one_shot = true
	
func _ready() -> void:
	add_child(timer)
	timer.timeout.connect(_on_timer_timeout)
	timer.start()
	# for later
	#animation_player.play("grow")

func _on_area_3d_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if event.is_action("interact"):
		killed.emit()
		queue_free()
		
func _on_timer_timeout() -> void:
	queue_free()
	
	
	
