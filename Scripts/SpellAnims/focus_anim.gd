extends AnimatedSprite2D

var anim_stage = 0
var anim_ended = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	


func anim():
	play("focusing")
	anim_stage = 1
	if animation_finished and anim_stage == 1:
		play("finished")
		anim_stage = 2
	if animation_finished and anim_stage == 2:
		anim_ended = true
		anim_stage = 0
		play("no_anim")







#
