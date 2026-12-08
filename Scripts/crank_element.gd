extends Node2D

@export var crank_id := "crank_default"
@export var target_revolutions := 11
@export var start_rotation_deg := -90.0
@export var min_radius := 12.0
@export var reversible := true

var hovering := false
var cranking := false
var done := false

var revolutions := 0
var total_angle := 0.0
var prev_angle := 0.0

const Test := {
	0: "Back to 0 turns",
	1: "1st turn complete",
	6: "6th turn complete",
	11: "All 11 turns complete"
}

func _ready() -> void:
	if crank_id in Global.cranks:
		var saved: Dictionary = Global.cranks[crank_id]
		revolutions = saved.get("revolutions", 0)
		total_angle = saved.get("total_angle", 0.0)
	done = revolutions >= target_revolutions
	rotation = deg_to_rad(start_rotation_deg) + total_angle

func _input(event: InputEvent) -> void:
	if not (event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT):
		return

	if event.pressed and hovering:
		cranking = true
		prev_angle = (get_global_mouse_position() - global_position).angle()
	elif not event.pressed:
		cranking = false
		_save()
		if not hovering:
			Input.set_default_cursor_shape(Input.CURSOR_ARROW)

#I can't quite figure out how to do roations better so this is what it is for now
func _physics_process(_delta: float) -> void:
	if not cranking:
		return

	var to_mouse := get_global_mouse_position() - global_position
	if to_mouse.length() < min_radius:
		return

	var angle := to_mouse.angle()
	var delta := wrapf(angle - prev_angle, -PI, PI)
	prev_angle = angle

	if not reversible and delta <= 0.0:
		return

	var max_angle := target_revolutions * TAU
	total_angle = clampf(total_angle + delta, 0.0, max_angle)
	rotation = deg_to_rad(start_rotation_deg) + total_angle

	var new_revs := target_revolutions if total_angle >= max_angle - 0.0001 else int(floor(total_angle / TAU))
	if new_revs != revolutions:
		revolutions = new_revs
		if revolutions in Test:
			#I'm not very confident with this part. I did some googling but it seems kind of iffy.
			print("[%s] %s" % [crank_id, Test[revolutions]])

	done = revolutions >= target_revolutions
	_save()

func _save() -> void:
	Global.cranks[crank_id] = {
		"revolutions": revolutions,
		"total_angle": total_angle,
		"current_angle": rotation
	}

func _on_area_2d_mouse_entered() -> void:
	hovering = true
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)

func _on_area_2d_mouse_exited() -> void:
	hovering = false
	if not cranking:
		Input.set_default_cursor_shape(Input.CURSOR_ARROW)
