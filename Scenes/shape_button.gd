extends Interactable3D
class_name ShapedButton

var active: bool

@onready var shape: Shape = $ShapeSprite
@onready var model = $MeshInstance3D

func toggle() -> void:
	active = not active
	if active:
		turn_on()
	else:
		turn_off()

func led_state_on(set_on: bool) -> void:
	pass

func interact_handle() -> void:
	toggle()

func _ready() -> void:
	super._ready()
	var mat = model.get_active_material(0).duplicate()
	model.material_override = mat
	turn_off()
	
func turn_on() -> void:
	model.material_override.emission_enabled = true
	active = true
	
func turn_off() -> void:
	model.material_override.emission_enabled = false
	active = false
