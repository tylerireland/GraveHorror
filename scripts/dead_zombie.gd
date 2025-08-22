extends AnimatedSprite2D

@export_enum("leaning","laying","z_leaning","z_laying") var animation_type: String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	play(animation_type)
