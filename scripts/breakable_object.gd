class_name BreakableProp
extends Node2D

@export var health : float = 2.0
@export var has_loot : bool = false

func attacked(attack : AttackComponent):
	health -= attack.damage
	
	if health <= 0:
		if has_loot:
			_drop_loot()
		else:
			queue_free()
	else:
		_flash()
		
func _drop_loot() -> void:
	pass

func _flash() -> void:
	pass
		
