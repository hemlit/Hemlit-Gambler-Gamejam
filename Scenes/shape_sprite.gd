extends Node3D
class_name Shape

@onready var sprite = $Sprite3D
var current_index := 0


func initialize(index: int = -1) -> void:
	current_index = index
	if current_index == -1:
		current_index = randi() % Global.UNIQUE_SHAPE_COUNT
	
	set_atlas_from_index(current_index)

func set_atlas_from_index(n: int) -> void:
	assert(n < Global.UNIQUE_SHAPE_COUNT, "Atlas outside the valid index range, max: %s got: %s" % [Global.UNIQUE_SHAPE_COUNT, n])
	current_index = n
	var atlas := sprite.texture.duplicate() as AtlasTexture
	atlas.region = Rect2((n % 8) * 480, (n / 8) * 480, 480, 480)
	sprite.texture = atlas

func _process(delta: float) -> void:
	pass
