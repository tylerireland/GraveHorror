class_name Turret
extends PlaceableObject


const H_PROJECTILE = preload("res://pvz/h_projectile.tscn")
@onready var barrel: Node2D = $Barrel
@onready var shot_delay: Timer = $ShotDelay
var delay = 1.00

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if initialized:
		if target_area.get_overlapping_bodies().size() > 0 and shot_delay.is_stopped():
			shot_delay.start(delay)
		if target_area.get_overlapping_bodies().size() == 0:
			shot_delay.stop()
	else:
		super._physics_process(delta)


func _on_shot_delay_timeout() -> void:
	var projectile = H_PROJECTILE.instantiate()
	barrel.add_child(projectile)
