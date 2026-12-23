extends StaticBody2D

@onready var player: CharacterBody2D = $"../Player"

var isTalkable = true
var Name = "james"
var Dialogue = [
	"i like shorts!",
	"...not yt shorts"
	]


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	#Dissappear in fights
	if player.enemy != self and player.fighting == true:
		visible = false
	elif player.over_world == true:
		visible = true
	
	#Fake 3d space
	if player.position.y <= position.y:
		z_index = 15
	elif player.position.y >= position.y:
		z_index = 5
