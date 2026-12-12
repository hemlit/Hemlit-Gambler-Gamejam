extends Control

var elapsed: float = 0
var center_x: float

@onready var countdown_timer = $CountdownTimer
@onready var drop_label = $DropLabel

var enabled: bool = true
var start_position: Vector2
func _ready() -> void:
	start_position = countdown_timer.position
	center_x = get_viewport_rect().size.x / 2.0

func start_animation() -> void:
	start_position = countdown_timer.position
	elapsed = 0
	
func stop_animation() -> void:
	enabled = false
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not enabled:
		return
	elapsed += delta
	countdown_timer.position.x = center_x + sin(elapsed * 0.3) * 200.0
	countdown_timer.position.y = start_position.y + sin(elapsed * 2) * 10

func activate_drop_label() -> void:
	drop_label.visible = true

func deactivate_drop_label() -> void:
	drop_label.visible = false
