extends Node

var cranks: Dictionary = {}

signal timer_finished

@export var default_time: float = 300.0
@onready var time_left: float = default_time

const DEBUG = false

var running := false
const UNIQUE_SHAPE_COUNT = 24

func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	if not running:
		return

	time_left = maxf(time_left - delta, 0.0)
	if time_left == 0.0:
		running = false
		timer_finished.emit()

func start_timer(seconds := -1.0) -> void:
	if seconds >= 0.0:
		time_left = seconds
	elif time_left <= 0.0:
		time_left = default_time
	running = true

func stop_timer(reset := false) -> void:
	running = false
	if reset:
		time_left = default_time

func add_time(s: int) -> void:
	time_left += s
