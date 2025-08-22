extends Button

@export var object : PackedScene
@export var cost : int
@onready var cost_display: RichTextLabel = $Price

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	cost_display.push_font_size(8)
	cost_display.text = str(cost)

func _on_pressed() -> void:
	if get_tree().get_root().get_child(1).points >= cost:
		var new_object = object.instantiate()
		get_tree().get_root().add_child(new_object)
		get_tree().get_root().get_child(1).dragged_object = new_object
		get_tree().get_root().get_child(1).points -= cost
