extends Node2D

@onready var danger_area: Area2D = $DangerArea
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
var damage : float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	animated_sprite.play("default")

func _on_animated_sprite_2d_animation_finished() -> void:
	queue_free()

func _on_danger_area_body_entered(body: Node2D) -> void:
	if body is Entity:
		body.attacked(damage)
