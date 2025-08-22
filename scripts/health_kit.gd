class_name HealthKit
extends PickableItem

@export var heal_amount : float = 2.5

func use() -> void:
	if get_parent().add_health(heal_amount):
		queue_free()

func _on_pickup_area_body_entered(body: Node2D) -> void:
	super._on_pickup_area_body_entered(body)
	if body is Player:
		body.health_kit = self
