extends StaticBody2D


@onready var spawner: Node2D = %Spawner
@export var total_enemies : int
@export var spawn_delay : float
@onready var enemy = preload("res://scenes/enemy.tscn")
@onready var timer: Timer = $Timer
@export var enemy_container_node : Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	z_index = position.y
	timer.set_wait_time(spawn_delay)
	timer.start(spawn_delay)

func _on_timer_timeout() -> void:
	if total_enemies > 0 and enemy_container_node.get_child_count() < enemy_container_node.get_meta("max_enemies"):
		var new_enemy = enemy.instantiate()
		new_enemy.health = randi_range(2,6)
		new_enemy.speed = randf_range(10,25)
		new_enemy.strength = randi_range(1,1)
		enemy_container_node.add_child(new_enemy) #The last node should hold the enemies
		new_enemy.global_position = spawner.global_position
		total_enemies -= 1
