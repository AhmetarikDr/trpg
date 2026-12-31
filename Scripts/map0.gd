extends TileMapLayer

@onready var overworld_music: AudioStreamPlayer = $OverworldMusic
@onready var player: CharacterBody2D = $"../Player"

#Map spesific actions, playing music, special events and such.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player.over_world == true and overworld_music.playing == false:
		if player.fightStarted == false:
			overworld_music.play()
	elif player.over_world == false and player.fightStarted == true:
		overworld_music.stop()
		
