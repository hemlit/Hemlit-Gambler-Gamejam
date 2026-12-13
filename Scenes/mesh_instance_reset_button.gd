extends MeshInstance3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_reset_button_input_event(camera: Node, event: InputEvent, event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if event.is_action("interact"):
		var mat = get_active_material(0) as StandardMaterial3D
		var tween = create_tween()
		tween.tween_property(mat, "emission_energy_multiplier", 10.0 if mat.emission_energy_multiplier == 0.0 else 0.0, 0.1)
