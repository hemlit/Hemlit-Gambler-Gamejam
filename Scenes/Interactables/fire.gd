extends Node3D


@onready var animated_sprite: AnimatedSprite3D = $AnimatedSprite3D

var fire_inside_extinguisher: bool = false
var seconds_to_live: float
# Called when the node enters the scene tree for the first time.
var frame_count: int
func _ready() -> void:
	seconds_to_live = LevelManager.FireSecondsToLive()
	frame_count = animated_sprite.sprite_frames.get_frame_count("default")
	play_animation()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if fire_inside_extinguisher and Input.is_action_pressed("interact"):
		seconds_to_live -= delta
		if seconds_to_live <= 0:
			queue_free()


func play_animation() -> void:
	animated_sprite.frame = randi() % frame_count
	animated_sprite.play("default")


func _on_area_3d_area_entered(area: Area3D) -> void:
	if area.name == "FireArea":
		return
	fire_inside_extinguisher = true

func _on_fire_area_area_exited(area: Area3D) -> void:
	if area.name == "FireArea":
		return
	fire_inside_extinguisher = false
