extends StaticBody2D

@onready var player: CharacterBody2D = $"../../Player"
@onready var battle_music: AudioStreamPlayer = $BattleVapor
@onready var target_button: TextureButton = $CollisionShape2D/TargetButton
@onready var group: Node2D = $".."
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

var isTalkable = false
var Name = "Tractor"
var Dialogue = [
	"Vrrrrrr!"
	]
var MAX_HP = 350
var HP = 350
var ATK = 100.0
#(status immunity, weaknesses and resistances against specific types...)
var RESISTANCE = 100.0 #50 means 2x, 150 means 0.66x. be carefull
var nullRes = 100.0 #80/125 is 1.2x more/less
var fireRes = 90.0 #66/150 is 1.5x more/less
var elecRes = 66.0 #50/200 means twice/half
var iceRes = 120.0 #33/300 means thrice/third
var watRes = 100.0
var natuRes = 150.0 #25/400 means four times/quarter damage
var airRes = 100.0
var deathRes = 100.0 #20/500
var holyRes = 100.0 #90/111
var spaceRes = 100.0
var techRes = 100.0
var dragRes = 100.0 #95/105
var physRes = 200.0
var EquippedSpells
var ChosenSpell
var RAW_DMG = 0.0
var RAW_TYPE = []


func _ready() -> void:
	EquippedSpells = [player.doas.LoAS[1],player.doas.LoAS[18]]


func _process(delta: float) -> void:
	if player.enemy == group:
		if player.EnemyTurn == true:
			if player.target == self:
				for i in player.doas.multi: #ts HAS TO change
					resCalc()
					HP -= floor((player.RAW_DMG * 100.0) / RESISTANCE )
				if HP <= 0:
					HP = 0
					animated_sprite_2d.play("dead")
					target_button.disabled = true
				elif HP > MAX_HP:
					HP = MAX_HP
				print("enemy health: ", HP)
				player.doas.multi = 1
				player.target = null
			
			attack()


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


func attack():
	choosing()
	RAW_DMG = player.doas.DoAS.get(ChosenSpell).get("power") * (ATK / 100)
	#MANA calcs (only in human-like/non-magical enemies)
	RAW_TYPE = player.doas.DoAS.get(ChosenSpell).get("type")
	effectCheck()


func choosing():
	if HP <= 100:
		ChosenSpell = EquippedSpells[0]
	else:
		ChosenSpell = EquippedSpells[1]


func _on_target_button_button_up() -> void:
	player.target = self


func effectCheck():
	if "heal" in player.doas.DoAS.get(ChosenSpell).get("effect"):
		RAW_DMG = -RAW_DMG
	if "multi5" in player.doas.DoAS.get(ChosenSpell).get("effect"):
		player.doas.multi = 5


#
