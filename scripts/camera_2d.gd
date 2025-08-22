extends Camera2D

@export var Player : CharacterBody2D
@export var Camera_Zoom = 1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	zoom = Vector2(Camera_Zoom,Camera_Zoom)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Player:
		position = Player.position
		if Input.is_action_just_released("zoom_in") and Camera_Zoom < 5:
			Camera_Zoom += 0.5
			zoom = Vector2(Camera_Zoom, Camera_Zoom)
		if Input.is_action_just_released("zoom_out") and Camera_Zoom > 1:
			Camera_Zoom -= 0.5
			zoom = Vector2(Camera_Zoom, Camera_Zoom)
	
	
