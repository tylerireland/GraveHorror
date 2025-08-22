class_name HProjectile
extends Node2D

# private variables
var speed : float = 100.0
var damage : float = 1.00
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_as_top_level(true)
	global_position = get_parent().global_position

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	move_local_x(delta * speed)

func _on_danger_zone_body_entered(body: Node2D) -> void:
	if body is PvZZombie:
		body.attacked(damage)
	queue_free()
