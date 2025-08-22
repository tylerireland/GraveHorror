class_name Explosive
extends PickableItem

# public variables
@export var blast_radius : float
@export var damage : float
@export var fuse_time : float

# private variables
var throw_tween : Tween
@onready var fuse_timer: Timer = $FuseTimer
var throw : bool = false
const explosion = preload("res://explosion.tscn")

func _ready() -> void:
	throw_tween = Tween.new()
	super._ready()
		
func use() -> void:
	set_as_top_level(true)
	global_position = get_parent().global_position
	look_at(get_global_mouse_position())
	_throw_explosive()
	get_parent().item_equipped = null
	get_parent().explosive = null
	sprite.visible = true
	throw = true
	fuse_timer.start(fuse_time)
	

func _physics_process(delta: float) -> void:
	if not throw:
		super._physics_process(delta)
	
func _on_pickup_area_body_entered(body: Node2D) -> void:
	if body is Player and body.explosive == null:
		player = body
		reparent(body)
		sprite.visible = false
		pickup_area.queue_free()
		body.explosive = self
		
func _on_fuse_timer_timeout() -> void:
	var new_explosion = explosion.instantiate()
	new_explosion.damage = damage
	get_tree().get_root().add_child(new_explosion)
	new_explosion.global_position = global_position
	SoundManager.play(Random.pick(Sound.RANDOM_EXPLOSION))
	queue_free()
	
func _throw_explosive() -> void:
	const pixels_per_strength = 100
	var total_pixels_to_move = pixels_per_strength * get_parent().strength
	var mouse_direction = (get_global_mouse_position() - global_position).normalized()
	var target_position = global_position + (mouse_direction * total_pixels_to_move)
	if global_position.distance_to(target_position) > global_position.distance_to(get_global_mouse_position()):
		target_position = get_global_mouse_position()
		
	get_tree().create_tween().tween_property(self, "global_position", target_position, 0.25).set_ease(Tween.EASE_IN_OUT)
	
