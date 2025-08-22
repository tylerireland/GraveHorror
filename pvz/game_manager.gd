class_name GameManager
extends Node2D

@onready var spawner: Node2D = $Spawner
@onready var player: PvZPlayer = $Player
@onready var points_label: RichTextLabel = $CanvasLayer/Points
@onready var round_label: RichTextLabel = $CanvasLayer/Round

# Game Info
var points : int = 0
var round : int = 1
# Zombie Info
@export var max_zombies : int
var total_zombies : int
var zombie_difficulty : Array[int] = [1,2,3]

# Timers
var spawn_delay_timer : Timer
@export var spawn_delay_time : float
var round_delay_timer : Timer
@export var round_delay_time : float

# Grid Info
var dragged_object : StaticBody2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	round_label.text = str(round)
	spawn_delay_timer = Timer.new()
	round_delay_timer = Timer.new()
	add_child(spawn_delay_timer)
	add_child(round_delay_timer)
	
	round_delay_timer.timeout.connect(on_round_delay_timeout)
	spawn_delay_timer.timeout.connect(on_spawn_delay_timeout)
	round_delay_timer.start(round_delay_time)

func _process(delta: float) -> void:
	points_label.text = str(points)
	
	
func on_round_delay_timeout() -> void:
	total_zombies = 0
	round_delay_timer.stop()
	spawn_delay_timer.start(spawn_delay_time)
	total_zombies += 3
	spawn_delay_time -= 0.2

func on_spawn_delay_timeout() -> void:
	spawner.spawn_zombie()
	total_zombies += 1
	
	if total_zombies == max_zombies:
		spawn_delay_timer.stop()
		round += 1
		round_label.text = str(round)
		round_delay_timer.start(round_delay_time)
