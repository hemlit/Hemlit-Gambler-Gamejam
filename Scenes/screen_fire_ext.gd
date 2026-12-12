extends Control

var size_x: float
var size_y: float

var game_manager: GameManager

var velocity: Vector2
@onready var texture = $TextureRect

func _ready() -> void:
	assert(game_manager != null, "Cannot instantiate fire ext without game_manager")
	position = 0.5 * get_viewport_rect().size
	size_x = texture.size.x
	size_y = texture.size.y
	velocity = Vector2(
		(pow(-1.0, randi() % 2)) * randf_range(40.0, 150.0),
		randf_range(-50.0, -150.0)
	)

func _physics_process(delta: float) -> void:
	position += velocity * delta
	
	var screen_size = get_viewport_rect().size

	if position.x <= 0 or position.x + size_x >= screen_size.x:
		velocity.x *= -1

	if position.y <= 0 or position.y + size_y >= screen_size.y:
		velocity.y *= -1


func _on_button_pressed() -> void:
	game_manager.fire_ext_picked_up()
	queue_free()
