extends Button

func _on_pressed() -> void:
	var object = get_tree().get_root().get_child(1).dragged_object
	if object:
		add_child(object)
		object.global_position = global_position + Vector2(8,8)
		get_tree().get_root().get_child(1).dragged_object = null
		object.initialize()		
