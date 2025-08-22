class_name Enemy
extends Entity

@export var attack_delay : float
@onready var timer: Timer = $Timer
@onready var attack_area: Area2D = $AttackArea
@onready var navigation_agent: NavigationAgent2D = $NavigationAgent2D
@onready var random_position_timer: Timer = $RandomPositionTimer

@onready var melee: Melee = $Melee

var target: CharacterBody2D
var acceleration : float = 50
var chase_speed
var walk_speed
var random_position
var attacking : bool = false
func _ready() -> void:
	random_position_timer.start(5)
	timer.set_one_shot(true)
	walk_speed = speed
	chase_speed = speed * 2.25
	random_position = Random.random_map_position()
	super._ready()
	
func _physics_process(delta: float) -> void:
	if target:
		speed = chase_speed
		animated_sprite.speed_scale = 2
		navigation_agent.target_position = target.global_position
	elif navigation_agent.target_position != random_position:
		speed = walk_speed
		navigation_agent.target_position = random_position
		animated_sprite.speed_scale = 1
	
	if not attacking:
		velocity = global_position.direction_to(navigation_agent.get_next_path_position()) * speed
		
	super._physics_process(delta)

		
func _on_target_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		target = body
		
func _on_target_area_body_exited(body: Node2D) -> void:
	if body.is_in_group("Player"):
		target = null

func _process(delta: float) -> void:
	super._process(delta)
	for body in attack_area.get_overlapping_bodies():
		if body == target and timer.is_stopped():
			attacking = true
			velocity = Vector2.ZERO
			timer.start(randf_range(0,1.00))
			
	if attack_area.get_overlapping_bodies().size() < 1 and not timer.is_stopped():
		attacking = false
		timer.stop()

func _on_attack_delay_timeout() -> void:
	melee.look_at(target.global_position)
	melee.use()

func _on_random_position_timer_timeout() -> void:
	random_position = Random.random_map_position()

func _on_navigation_agent_2d_target_reached() -> void:
	random_position = Random.random_map_position()
