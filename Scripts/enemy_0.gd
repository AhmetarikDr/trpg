extends StaticBody2D

@onready var player: CharacterBody2D = $"../../Player"
@onready var battle_music: AudioStreamPlayer = $AudioStreamPlayer
@onready var target_button: TextureButton = $CollisionShape2D/TargetButton
@onready var group: Node2D = $".."
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

var isTalkable = false
@export var Name = "Ball of Knowledge"
@export var Dialogue = [
	"U know ball"
	]
@export var MAX_HP = 150
@export var HP = 150
@export var ATK = 100.0
#(status immunity, weaknesses and resistances against specific types...)
@export var RESISTANCE = 100.0 #50 means 2x, 150 means 0.66x. be carefull
@export var nullRes = 100.0 #80/125 is 1.2x more/less
@export var fireRes = 100.0 #66/150 is 1.5x more/less
@export var elecRes = 100.0 #50/200 means twice/half
@export var iceRes = 100.0 #33/300 means thrice/third
@export var watRes = 100.0
@export var natuRes = 100.0 #25/400 means four times/quarter damage
@export var airRes = 100.0
@export var deathRes = 66.0 #20/500
@export var holyRes = 150.0 #90/111
@export var spaceRes = 90.0
@export var techRes = 100.0
@export var dragRes = 100.0 #95/105
@export var physRes = 80.0
@export var equippingSpells = [18,18]
var EquippedSpells = []
var chosenSpell
var RAW_DMG = 0.0
var RAW_TYPE = []
var multi = 1
var target
var statusEffects = {
	"green":1
}
var stunned = false
var dead = false #if hp == 0

func _ready() -> void:
	for i in len(equippingSpells):
		EquippedSpells.append(player.doas.LoAS[equippingSpells[i - 1]])


func _process(delta: float) -> void:
	pass
	#if player.enemy == group:
		#if player.EnemyTurn == true:
			#if player.target == self:
				#for i in player.multi: #ts HAS TO change
					#resCalc()
					#HP -= floor((player.RAW_DMG * 100.0) / RESISTANCE )
				#if HP <= 0:
					#HP = 0
					#animated_sprite_2d.play("dead")
					#target_button.disabled = true
				#elif HP > MAX_HP:
					#HP = MAX_HP
				#print("enemy health: ", HP)
				#player.target = null
			
			
	

func resCalc():
	var type1
	var type2
	var type3
	
	
	if player.RAW_TYPE == []:
		pass
	else:
		if player.RAW_TYPE[0] == "Null":
			type1 = nullRes
		elif player.RAW_TYPE[0] == "Fire":
			type1 = fireRes
		elif player.RAW_TYPE[0] == "Lightning":
			type1 = elecRes
		elif player.RAW_TYPE[0] == "Ice":
			type1 = iceRes
		elif player.RAW_TYPE[0] == "Water":
			type1 = watRes
		elif player.RAW_TYPE[0] == "Nature":
			type1 = natuRes
		elif player.RAW_TYPE[0] == "Air":
			type1 = airRes
		elif player.RAW_TYPE[0] == "Death":
			type1 = deathRes
		elif player.RAW_TYPE[0] == "Holy":
			type1 = holyRes
		elif player.RAW_TYPE[0] == "Space":
			type1 = spaceRes
		elif player.RAW_TYPE[0] == "Techno":
			type1 = techRes
		elif player.RAW_TYPE[0] == "Dragon":
			type1 = dragRes
		elif player.RAW_TYPE[0] == "Physical":
			type1 = physRes
	
	if len(player.RAW_TYPE) >= 2:
		if player.RAW_TYPE[1] == "Null":
			type2 = nullRes
		elif player.RAW_TYPE[1] == "Fire":
			type2 = fireRes
		elif player.RAW_TYPE[1] == "Lightning":
			type2 = elecRes
		elif player.RAW_TYPE[1] == "Ice":
			type2 = iceRes
		elif player.RAW_TYPE[1] == "Water":
			type2 = watRes
		elif player.RAW_TYPE[1] == "Nature":
			type2 = natuRes
		elif player.RAW_TYPE[1] == "Air":
			type2 = airRes
		elif player.RAW_TYPE[1] == "Death":
			type2 = deathRes
		elif player.RAW_TYPE[1] == "Holy":
			type2 = holyRes
		elif player.RAW_TYPE[1] == "Space":
			type2 = spaceRes
		elif player.RAW_TYPE[1] == "Techno":
			type2 = techRes
		elif player.RAW_TYPE[1] == "Dragon":
			type2 = dragRes
		elif player.RAW_TYPE[1] == "Physical":
			type2 = physRes
	
	if len(player.RAW_TYPE) >= 3:
		if player.RAW_TYPE[2] == "Null":
			type3 = nullRes
		elif player.RAW_TYPE[2] == "Fire":
			type3 = fireRes
		elif player.RAW_TYPE[2] == "Lightning":
			type3 = elecRes
		elif player.RAW_TYPE[2] == "Ice":
			type3 = iceRes
		elif player.RAW_TYPE[2] == "Water":
			type3 = watRes
		elif player.RAW_TYPE[2] == "Nature":
			type3 = natuRes
		elif player.RAW_TYPE[2] == "Air":
			type3 = airRes
		elif player.RAW_TYPE[2] == "Death":
			type3 = deathRes
		elif player.RAW_TYPE[2] == "Holy":
			type3 = holyRes
		elif player.RAW_TYPE[2] == "Space":
			type3 = spaceRes
		elif player.RAW_TYPE[2] == "Techno":
			type3 = techRes
		elif player.RAW_TYPE[2] == "Dragon":
			type3 = dragRes
		elif player.RAW_TYPE[2] == "Physical":
			type3 = physRes
	
	if len(player.RAW_TYPE) == 1:
		RESISTANCE = type1
	elif len(player.RAW_TYPE) == 2:
		RESISTANCE = (type1 + type2) / 2
	elif len(player.RAW_TYPE) == 3:
		RESISTANCE = (type1 + type2 + type3) / 3


func ChooseAttack():
	if HP <= 100:
		chosenSpell = EquippedSpells[0]
	else:
		chosenSpell = EquippedSpells[1]

func ChooseTarget():
	target = player
	print("enemy: chosen target")

func _on_target_button_button_up() -> void:
	player.target = self


func effectCheck():
	if "heal" in player.doas.DoAS.get(chosenSpell).get("effect"):
		RAW_DMG = -RAW_DMG
	if "multi5" in player.doas.DoAS.get(chosenSpell).get("effect"):
		multi = 5
	else:
		multi = 1

func statusCheck():
	if "green" in statusEffects.keys():
		print(statusEffects.get("green")) #1111111
