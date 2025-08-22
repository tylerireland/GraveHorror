class_name Random

static func random_map_position() -> Vector2:
	return Vector2(randf_range(0,1330), randf_range(0,968))
	
static func pick(array : Array):
	return array.get(randi_range(0,array.size()-1))
	
