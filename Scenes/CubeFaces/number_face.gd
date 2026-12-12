extends Face


const shapes_tscn = preload("res://Scenes/ShapeSprite.tscn")

@export var leds: Array[Led]

@onready var screen_shapes_collection = $ScreenShapes
@onready var screen_mesh = $ScreenMesh
@onready var shaped_buttons_node = $ShapedButtons
@onready var shaped_buttons_collection: Array[ShapedButton] = []

var solved_flag: bool = false

var correct_configuration: Array[int] = []

const AVAILABLE_BUTTONS = 12


func _ready() -> void:
	turn_leds_off()
	for node in shaped_buttons_node.get_children():
		var button: ShapedButton = node as ShapedButton
		shaped_buttons_collection.append(button)
		button.interacted.connect(_on_button_change)
	reset_with_level(0)


func is_solved() -> bool:
	return solved_flag


func reset_with_level(level: int) -> void:
	solved_flag = false
	turn_leds_off()
	for child in screen_shapes_collection.get_children():
		child.queue_free()
	
	var shape_count = 3 
	if level > 8:
		shape_count = randi_range(6, 7)
	if level > 4:
		shape_count = randi_range(4, 5)
		
	generate_random_shapes(shape_count)
		
	
func generate_random_shapes(count: int) -> void:
	assert(count <= 8, "Do not generate more than 8 shapes")
	var numbers: Array[int] = []
	for i in range(Global.UNIQUE_SHAPE_COUNT):
		numbers.append(i)
		
	numbers.shuffle()
	numbers.resize(AVAILABLE_BUTTONS)
	for button_index in range(AVAILABLE_BUTTONS):
		var button = shaped_buttons_collection[button_index]
		button.shape.set_atlas_from_index(numbers[button_index])
		button.shape.rotation.y = randi_range(0, 3) * PI / 2
	
	numbers.shuffle()
	numbers.resize(count)
	correct_configuration = numbers.duplicate()
	
	for n in numbers:
		var shape = shapes_tscn.instantiate() as Shape
		screen_shapes_collection.add_child(shape)
		shape.initialize(n)
		
		shape.rotation.y = randi_range(0, 3) * PI / 2
		shape.scale = Vector3.ONE * randf_range(0.04, 0.12)
		
		var sprite = shape.get_node("Sprite3D") as Sprite3D
		var half_size = sprite.pixel_size * Vector2(sprite.texture.get_width(), sprite.texture.get_height()) * 0.5 * Vector2(shape.scale.x, shape.scale.y)

		var area = screen_mesh.mesh.get_aabb()
		shape.position.x = randf_range(area.position.x + half_size.x, area.end.x - half_size.x)
		shape.position.z = randf_range(area.position.z + half_size.y, area.end.z - half_size.y)


func turn_leds_on() -> void:
	for led in leds:
		led.turn_on()
		
func turn_leds_off() -> void:
	for led in leds:
		led.turn_off()

func _on_button_change() -> void:
	var activated_buttons = shaped_buttons_collection.filter(func(b: ShapedButton): return b.active)
	var selected_shapes = activated_buttons.map(func(b: ShapedButton): return b.shape.current_index)
	
	if selected_shapes.size() == correct_configuration.size() and selected_shapes.all(func(n): return correct_configuration.has(n)):
		solved_flag = true
		turn_leds_on()
	else:
		solved_flag = false
		turn_leds_off()
