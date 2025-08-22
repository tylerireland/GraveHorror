extends Sprite2D

@export var player : Player
const pistol : Texture2D = preload("res://Used Assets/Pickable Items and Weapons/Zombie-Tileset---_0334_Capa-335.png")
const knife : Texture2D = preload("res://Used Assets/Pickable Items and Weapons/Zombie-Tileset---_0338_Capa-339.png")
const health_kit : Texture2D = preload("res://Used Assets/Pickable Items and Weapons/Zombie-Tileset---_0340_Capa-341.png")
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	visible = true
	if player.item_equipped:
		if player.item_equipped is Firearm:
			texture = pistol
		elif player.item_equipped is Melee:
			texture = knife
		elif player.item_equipped is HealthKit:
			texture = health_kit
