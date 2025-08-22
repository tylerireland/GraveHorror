class_name Firearm
extends PickableItem

# public variables
@export var firepower : float ## Speed of the projectiles
@export var damage : float
@export var full_auto : bool = false
@export var fire_rate : float ## Time between shots (in milliseconds)
# private variables
const projectile = preload("res://scenes/projectile.tscn")
var shots_per_burst : int = 1

func _ready() -> void:
	super._ready()
	fire_rate = fire_rate/1000
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func use() -> void:
	if full_auto:
		while Input.is_action_pressed("attack"):
			var new_projectile = projectile.instantiate()
			new_projectile.speed = firepower
			add_child(new_projectile)
			SoundManager.play(Random.pick(Sound.RANDOM_GUN_SHOT))
			await get_tree().create_timer(fire_rate).timeout
	else:
		var new_projectile = projectile.instantiate()
		new_projectile.speed = firepower
		add_child(new_projectile)
		SoundManager.play(Random.pick(Sound.RANDOM_GUN_SHOT))

func _on_pickup_area_body_entered(body: Node2D) -> void:
	super._on_pickup_area_body_entered(body)
	if body is Player:
		body.firearm = self
	
	
