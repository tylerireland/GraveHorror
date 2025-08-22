extends RichTextLabel

@export var player : Player
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text = "Weapon Equipped"


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_item_change(name : String):
	text = "Weapon Equipped : " + name
