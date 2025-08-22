class_name PickableItem
extends Node2D

# public variables
@export var sprite : Sprite2D
@export var pickup_area : Area2D

# private variables
var float_index = 1.00
var player : Player

func _ready() -> void:
	if pickup_area:
		pickup_area.body_entered.connect(_on_pickup_area_body_entered)
	
func _physics_process(delta: float) -> void:
	if player:
		global_position = player.global_position
	else:
		float_index += 0.05
		position.y += sin(float_index)/10

func _on_pickup_area_body_entered(body: Node2D) -> void:
	if body is Player:
		player = body
		reparent(body)
		sprite.visible = false
		pickup_area.queue_free()
	
func use() -> void:
	pass
