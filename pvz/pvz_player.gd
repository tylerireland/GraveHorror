class_name PvZPlayer
extends CharacterBody2D
# public variables
@onready var attack_delay_timer: Timer = $AttackDelay
@export var speed : float = 100.0
const H_PROJECTILE = preload("res://pvz/h_projectile.tscn")
@onready var shotgun: Sprite2D = $Shotgun

# private variables
var animation_to_play
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	attack_delay_timer.set_one_shot(true)

func _physics_process(delta: float) -> void:
	var input = Input.get_vector("left","right","up","down")
	velocity = input * speed
	
	animation_to_play = ("walk" if velocity.length() > 0.0 else "idle") + "_" + "right"
	animated_sprite.play(animation_to_play)
	
	move_and_slide()

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("attack") and attack_delay_timer.is_stopped():
		var projectile = H_PROJECTILE.instantiate()
		shotgun.get_child(0).add_child(projectile)
		attack_delay_timer.start(1)
