class_name WoodenBarrier
extends PlaceableObject


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if not initialized:
		super._physics_process(delta)
