extends Node2D

@onready var sfx_players : Array[AudioStreamPlayer2D] = [$Player1, $Player2, $Player3,$Player4, $Player5, $Player6]

func play(audio : AudioStream) -> void:
	for player in sfx_players:
		if not player.playing:
			player.stream = audio
			player.play()
