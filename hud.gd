extends Control

@export var player : Player
@onready var health_bar: TextureProgressBar = $HealthBar
@onready var stamina_bar: TextureProgressBar = $StaminaBar
@onready var hotbar: HBoxContainer = $Hotbar

var inventory_slots : Array

func _ready() -> void:
	inventory_slots = hotbar.get_children()
	if player:
		health_bar.max_value = player.max_health
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player:
		health_bar.value = player.health
		stamina_bar.value = player.stamina
		if player.firearm:
			inventory_slots.get(0).get_child(0).get_child(0).visible = true
		else:
			inventory_slots.get(0).get_child(0).get_child(0).visible = false
			
		if player.melee:
			inventory_slots.get(1).get_child(0).get_child(0).visible = true
		else:
			inventory_slots.get(1).get_child(0).get_child(0).visible = false
			
		if player.explosive:
			inventory_slots.get(2).get_child(0).get_child(0).visible = true
		else:
			inventory_slots.get(2).get_child(0).get_child(0).visible = false
			
		if player.health_kit:
			inventory_slots.get(3).get_child(0).get_child(0).visible = true
		else:
			inventory_slots.get(3).get_child(0).get_child(0).visible = false
