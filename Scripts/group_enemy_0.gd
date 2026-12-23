extends Node2D

@onready var player: CharacterBody2D = $"../Player"

var children = []
var enemyNum = 1
var RAW_DMG1 = 0.0
var RAW_DMG2 = 0.0
var RAW_DMG3 = 0.0
var RAW_TYPE = []


func _ready() -> void:
	children = get_children()
	if len(children) >= 2:
		enemyNum = 2
	if len(children) >= 3:
		enemyNum = 3


func _process(delta: float) -> void:
	
	if player.enemy == self:
		if children[0].battle_music.playing == false:
			children[0].battle_music.play()
		
		if enemyNum >= 1:
			RAW_DMG1 = children[0].RAW_DMG
		if enemyNum >= 2:
			RAW_DMG2 = children[1].RAW_DMG
			if children[1].visible == false:
				children[1].visible = true
		if enemyNum >= 3:
			RAW_DMG3 = children[2].RAW_DMG
			if children[2].visible == false:
				children[2].visible = true
			
	if player.enemy != self and player.fighting == true:
		visible = false
	elif player.over_world == true:
		visible = true


#
