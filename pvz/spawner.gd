extends Node2D

@onready var spawn_points : Array = get_children()
const zombie = preload("res://pvz/pvz_zombie.tscn")

func spawn_zombie() -> void:
	var new_zombie = zombie.instantiate()
	var spawn_point = Random.pick(spawn_points)
	spawn_point.add_child(new_zombie)
	new_zombie.global_position = spawn_point.global_position
