extends Interactable3D

@onready var animation_player = $AnimationPlayer

func _ready() -> void:
	super._ready()
	animation_player.play("button_glow")

func interact_handle() -> void:
	pass
