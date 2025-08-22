class_name Entity
extends CharacterBody2D

var face_direction = "down"
var animation_to_play = "idle_down"

# preloads
const blood = preload("res://scenes/blood.tscn")
const dead_entity = preload("res://scenes/dead_entity.tscn")
const blood_stain = preload("res://scenes/blood_stain.tscn")
#child components
@export var animated_sprite: AnimatedSprite2D

# variables
@export var speed : float
@export var strength : float
@export var max_health : float
var health : float
var group : String

func _ready() -> void:
	health = max_health
	
func _physics_process(delta: float) -> void:
	if velocity.length() > 0:
		_get_face_direction()
		
	animation_to_play = ("walk" if velocity.length() > 0.0 else "idle") + "_" + face_direction
	animated_sprite.play(animation_to_play)
	
	move_and_slide()

func _process(delta: float) -> void:		
	z_index = position.y

func attacked(damage : float) -> void:
	health -= damage
	if health <= 0:
		queue_free()
		var new_dead_entity = dead_entity.instantiate()
		if group == "Player":
			SoundManager.play(Sound.DIE)
			new_dead_entity.animation = "laying"
		else:
			new_dead_entity.animation = "z_laying"
			
		get_tree().get_root().add_child(new_dead_entity)
		new_dead_entity.position = position
	else:
		_flash()
		_bleed()
		SoundManager.play(Random.pick(Sound.RANDOM_HIT))

	
func _flash() -> void:
	animated_sprite.modulate = Color.CORAL
	await get_tree().create_timer(0.2).timeout
	animated_sprite.modulate = Color.WHITE

func _bleed() -> void:
	var new_blood = blood.instantiate()
	var new_blood_stain = blood_stain.instantiate()
	get_tree().get_root().add_child(new_blood)
	get_tree().get_root().add_child(new_blood_stain)
	new_blood.position = position
	new_blood_stain.position = position
	new_blood.z_index = z_index + 1
	
func get_my_group() -> void:
	for group_name in get_groups():
		if self.is_in_group(group_name):
			group = group_name

func _get_face_direction() -> void:
	if abs(velocity.x) > abs(velocity.y):
		face_direction = "left" if velocity.x < 0 else "right"
	else:
		face_direction = "up" if velocity.y < 0 else "down"
