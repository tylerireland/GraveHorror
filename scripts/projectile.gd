class_name Projectile
extends Node2D

# private variables
var speed : float = 1.00
var damage : float = 1.00
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	set_as_top_level(true)
	global_position = get_parent().global_position
	look_at(get_global_mouse_position())

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += transform.x * speed * delta

func _on_danger_zone_body_entered(body: Node2D) -> void:
	if body is Entity:
		body.attacked(damage)
	queue_free()
