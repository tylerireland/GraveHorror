class_name Attack
extends Node2D

# private variables
@onready var swing_animation: AnimatedSprite2D = $SwingAnimation
@onready var danger_area: Area2D = $DangerArea

func _ready() -> void:
	swing_animation.play("swing")

func set_mask(target_mask : int):
	danger_area.set_collision_mask_value(target_mask, true)
	
func _on_swing_animation_animation_finished() -> void:
	queue_free()

func _on_danger_area_body_entered(body: Node2D) -> void:
	if body is Entity:
		body.attacked(get_parent().strength)
		danger_area.queue_free()
