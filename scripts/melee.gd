class_name Melee
extends PickableItem

#public variables
@export var damage : float
# private variables
const attack = preload("res://scenes/attack.tscn")
var target_mask = 1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	super._ready()
		
func use() -> void:
	var new_attack = attack.instantiate()
	get_parent().add_child(new_attack)
	new_attack.set_mask(target_mask)
	new_attack.global_position = global_position 
	new_attack.rotation = rotation

func _on_pickup_area_body_entered(body: Node2D) -> void:
	super._on_pickup_area_body_entered(body)
	if body is Player:
		target_mask = 2
		body.melee = self
