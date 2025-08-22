class_name PlaceableObject
extends StaticBody2D

# public variables
@export var target_area: Area2D
@export var collision_body : CollisionShape2D
@export var max_health : float = 1.00
@export var sprite : Sprite2D
# private variables
@onready var health_bar: TextureProgressBar = $HealthBar
@onready var health = max_health
var initialized : bool = false

func _ready() -> void:
	#health_bar.max_value = max_health
	#health_bar.value = max_health
	set_collision_layer_value(3, false)
	if target_area:
		target_area.visible = false
	
func initialize() -> void:
	set_collision_layer_value(3, true)
	if target_area:
		target_area.visible = true
	initialized = true

func _physics_process(delta: float) -> void:
	position = get_global_mouse_position()
	
func take_damage(damage_amount : float) -> void:
	health -= damage_amount
	if health <= 0:
		queue_free()
	else:
		_flash()
		
func _flash() -> void:
	sprite.modulate = Color.BLACK
	await get_tree().create_timer(0.2).timeout
	sprite.modulate = Color.WHITE
	
