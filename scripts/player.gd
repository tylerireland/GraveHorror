class_name Player
extends Entity

# public variables
@export var dexterity : int = 1
@onready var attack_delay: Timer = $AttackDelay
@onready var stamina_regen_delay: Timer = $StaminaRegenDelay
@export var run_speed_multiplier = 1.50
@export var swing_cooldown : float = 1.0
@export var stamina : float = 100.0
# private variables
var item_equipped : PickableItem = null
var can_attack : bool = true
var regen_stamina : bool = true
var max_stamina : float

var firearm : Firearm
var melee : Melee
var explosive : Explosive
var health_kit : HealthKit

func _ready() -> void:
	super._ready()
	max_stamina = stamina
	attack_delay.start(1/dexterity)
	
func _physics_process(delta: float) -> void:
	var input = Input.get_vector("left","right","up","down")
	velocity = input * speed * 100
	
	if regen_stamina and  stamina < max_stamina:
		stamina += 1
		
	super._physics_process(delta)
	
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("run"):
		stamina_regen_delay.stop()
		regen_stamina = false
		speed *= run_speed_multiplier
		animated_sprite.speed_scale = 2
	if Input.is_action_pressed("run"):
		stamina -= 1
		if stamina <= 0:
			Input.action_release("run")
	if Input.is_action_just_released("run"):
		stamina_regen_delay.start(1)
		speed /= run_speed_multiplier
		animated_sprite.speed_scale = 1
	if Input.is_action_just_pressed("attack"):
		if item_equipped:
			item_equipped.look_at(get_global_mouse_position())
			item_equipped.use()
	if Input.is_action_just_pressed("equip_firearm"):
		if firearm:
			item_equipped = firearm
	if Input.is_action_just_pressed("equip_melee"):
		if melee:
			item_equipped = melee
	if Input.is_action_just_pressed("equip_explosive"):
		if explosive:
			item_equipped = explosive
	if Input.is_action_just_pressed("equip_healthkit"):
		if health_kit:
			item_equipped = health_kit
			
	super._process(delta)

func _on_attack_delay_timeout() -> void:
	can_attack = true

func add_health(value : float) -> bool:
	if health == max_health:
		return false
	if health + value > max_health:
		health = max_health
	else:
		health += value
	return true

func _on_stamina_regen_delay_timeout() -> void:
	regen_stamina = true
