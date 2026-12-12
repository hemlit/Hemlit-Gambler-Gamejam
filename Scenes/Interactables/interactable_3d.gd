class_name Interactable3D
extends Area3D


signal interacted


@export var enabled: bool = true
@export var action_type: StringName


var collision_shape: CollisionShape3D


func _ready() -> void:
	assert(get_children().size() > 0 or not (get_child(0) is CollisionShape3D), 
	"Interactable 3D first child should be a CollisionShape3D Node")
	assert(action_type != null, "Action type should be defined for interactable")
	
	collision_shape = get_child(0)
	input_event.connect(_on_input_event)


func _on_input_event(_camera: Node, event: InputEvent, _event_position: Vector3, _normal: Vector3, _shape_idx: int) -> void:
	if enabled and event.is_action_pressed(action_type):
		interact_handle()
		interacted.emit()
		

func interact_handle() -> void:
	assert(false, "Subclass Implementation")
