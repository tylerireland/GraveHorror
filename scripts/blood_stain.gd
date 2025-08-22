extends Sprite2D

const blood1 = preload("res://Used Assets/Random Blood Stains/Zombie-Tileset---_0384_Capa-385.png")
const blood2 = preload("res://Used Assets/Random Blood Stains/Zombie-Tileset---_0385_Capa-386.png")
const blood3 = preload("res://Used Assets/Random Blood Stains/Zombie-Tileset---_0386_Capa-387.png")
const blood4 = preload("res://Used Assets/Random Blood Stains/Zombie-Tileset---_0387_Capa-388.png")
const blood5 = preload("res://Used Assets/Random Blood Stains/Zombie-Tileset---_0388_Capa-389.png")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	texture = Random.pick([blood1,blood2,blood3,blood4,blood5])
