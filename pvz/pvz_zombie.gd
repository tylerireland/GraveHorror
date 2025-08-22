class_name PvZZombie
extends CharacterBody2D

# public variables
@export var speed: float
@export var health : float
@export var attack_time : float
@export var damage : float
# private variables
var animation_to_play
const swing_animation = preload("res://pvz/swing_animation.tscn")
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var attack_area: Area2D = $AttackArea
@onready var attack_timer: Timer = $AttackTimer
var target = null

func _ready() -> void:
	pass
	
func _physics_process(delta: float) -> void:
	velocity = Vector2.LEFT * speed
	
	animation_to_play = ("walk" if velocity.length() > 0.0 else "idle") + "_" + "left"
	animated_sprite.play(animation_to_play)
	
	move_and_slide()

func attacked(damage : float) -> void:
	health -= damage
	get_tree().get_root().get_child(1).points += 10
	_flash()
	if health <= 0:
		get_tree().get_root().get_child(1).points += 30
		queue_free()

func _on_attack_area_body_entered(body: Node2D) -> void:
	if body is PlaceableObject:
		print("yes")
		target = body
		attack_timer.start(attack_time)

func _on_attack_area_body_exited(body: Node2D) -> void:
	attack_timer.stop()


func _on_attack_timer_timeout() -> void:
	if target:
		print("SHHHWING")
		var new_swing = swing_animation.instantiate()
		add_child(new_swing)
		target.take_damage(damage)

func _flash() -> void:
	animated_sprite.modulate = Color.FIREBRICK
	await get_tree().create_timer(0.2).timeout
	animated_sprite.modulate = Color.WHITE
	
