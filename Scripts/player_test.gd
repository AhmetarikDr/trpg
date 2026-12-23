extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $OWAnimatedSprite2D
@onready var Fanimated_sprite_2d: AnimatedSprite2D = $FAnimatedSprite2D
@onready var battle_scene: AnimatedSprite2D = $Camera2D/BattleScene
@onready var ray_cast_2d: RayCast2D = $RayCast2D
@onready var camera_2d: Camera2D = $Camera2D
@onready var battleUI: Control = $BattleUI
@onready var escape_menu: Control = $EscapeMenu
@onready var doas: Node = $DictionaryOfAllSpells
@onready var target_button: TextureButton = $FAnimatedSprite2D/TargetButton


const WALKING_SPEED = 350 #will add run/walk button
const RUNNING_SPEED = 500

#Player RPG stats
var MAX_HP = 100
var HP = 100
var ATK = 100.0 #spell power
var MAX_MANA = 100
var MANA = 100
var RESISTANCE = 100.0 #50 means 2x, 150 means 0.66x. be carefull
var nullRes = 100.0 #80/125 is 1.2x more/less
var fireRes = 100.0 #66/150 is 1.5x more/less
var elecRes = 100.0 #50/200 means twice/half
var iceRes = 100.0 #33/300 means thrice/third
var watRes = 100.0
var natuRes = 100.0 #25/400 means four times/quarter damage
var airRes = 100.0
var deathRes = 100.0 #20/500
var holyRes = 100.0 #90/111
var spaceRes = 100.0
var techRes = 100.0
var dragRes = 100.0 #95/105
var physRes = 200.0

var SPEED = 500 #Overworld speed

var KnownSpells = []
var EquippedSpells = []
var chosenSpell

#Other impotant stuff
#var playable = true #overworld movement is active
var fightStarted = false #fighting just started/fighting start anim
var fightEnded = false #fight just ended
var fighting = false #when battle ui is visible
var direction = "right" #overworld looking dir
var directionX
var directionY
var interacted = null #what raycast hits
var dialCounter = 0 #which line of npc dialogue are u in
var turn = 0
var MyTurn = true #battle turn
var EnemyTurn = false #battle turn

#experiment!!!!
#@export var turn_order = [self] #doesn't have to be @export

var RAW_DMG = 0 #damage after player buff/stat calcs
var RAW_TYPE = [] #we need this cause active_spell_type resets
var enemy = null #the enemy you hit in ow, main enemy
var using_spell = false #a spell anim is active
var over_world = true
var anim_playing = false
var menu_open = false
var talking = false
var target
var enemyNum = 0 #
var battlePos = Vector2(-325, -90)
var enemyPos1 = Vector2(300, -100)
var enemyPos2 = Vector2(-150, -150)
var enemyPos3 = Vector2(150, 150)


func _ready() -> void:
	KnownSpells = doas.LoAS
	EquippedSpells = [doas.LoAS[22],doas.LoAS[6],doas.LoAS[0],doas.LoAS[2],doas.LoAS[3]]
#Equipment menu and stuff will be added

func _physics_process(delta: float) -> void:
	directionX = Input.get_axis("ui_left", "ui_right")
	directionY = Input.get_axis("ui_up", "ui_down")
	
	if anim_playing == true:
		animPlaying()
	
	if anim_playing == false:
		if Input.is_action_just_pressed("ui_cancel"):
			menuOpen()
	
	#OVERWORLD
	if over_world == true:
		_walking()
		
		#Overworld interact
		if Input.is_action_just_pressed("ui_accept"):
			interacted = ray_cast_2d.get_collider()
			if interacted is StaticBody2D:
				_talking()
	
	#coolest shit ever
	if fightStarted == true:
		Fanimated_sprite_2d.position = Fanimated_sprite_2d.position.lerp(battlePos, 0.1)
		enemy.position = enemy.position.lerp(camera_2d.global_position + enemyPos1, 0.1)
		if enemyNum >= 2:
			enemy.children[1].position = enemy.children[1].position.lerp(enemyPos2, 0.1)
		if enemyNum >= 3:
			enemy.children[2].position = enemy.children[2].position.lerp(enemyPos3, 0.1)
	elif fightEnded == true:
		Fanimated_sprite_2d.position = Fanimated_sprite_2d.position.lerp(Vector2(0,0), 0.1)
	
	#FIGHTINGOOOO
	if fighting == true:
		
		#Instead of whatever this is
		if MyTurn == true:
			fightMyTurn()
		if EnemyTurn == true:
			fightEnemyTurn()
		
		#We MIGHT use this
		#We ARE NOT doing this
		#turnOrder()
		
		if enemy.enemyNum == 1:
			if enemy.children[0].HP <= 0:
				fight_ended()
		elif enemy.enemyNum == 2:
			if enemy.children[1].HP <= 0 and enemy.children[0].HP <= 0:
				fight_ended()
		elif enemy.enemyNum == 3:
			if enemy.children[2].HP <= 0 and enemy.children[1].HP <= 0 and enemy.children[0].HP <= 0:
				fight_ended()
		
		#UI movement with kyb
		
		#Fight animations
		
		#Death

func _walking():
	#Overworld Movement
	if talking == true:
		return
	else:
		if directionX:
			velocity.x = directionX * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
		if directionY:
			velocity.y = directionY * SPEED
		else:
			velocity.y = move_toward(velocity.y, 0, SPEED)
		
		#Finding direction
		if Input.is_action_pressed("ui_left"):
			direction = "left"
			ray_cast_2d.target_position.x = -70
			ray_cast_2d.target_position.y = 0
		if Input.is_action_pressed("ui_right"):
			direction = "right"
			ray_cast_2d.target_position.x = 70
			ray_cast_2d.target_position.y = 0
		if Input.is_action_pressed("ui_up"):
			direction = "up"
			ray_cast_2d.target_position.x = 0
			ray_cast_2d.target_position.y = -90
		if Input.is_action_pressed("ui_down"):
			direction = "down"
			ray_cast_2d.target_position.x = 0
			ray_cast_2d.target_position.y = 90
			
			
		#Walking anim directions
		if directionX or directionY:
			if direction == "right":
				animated_sprite_2d.play("WalkRight")
			if direction == "left":
				animated_sprite_2d.play("WalkLeft")
			if direction == "up":
				animated_sprite_2d.play("WalkUp")
			if direction == "down":
				animated_sprite_2d.play("WalkDown")
			
		#Idle anim directions
		if directionX == 0 and directionY == 0:
			if direction == "right":
				animated_sprite_2d.play("IdleRight")
			if direction == "left":
				animated_sprite_2d.play("IdleLeft")
			if direction == "up":
				animated_sprite_2d.play("IdleUp")
			if direction == "down":
				animated_sprite_2d.play("IdleDown")
		
		move_and_slide()

func _talking():
	if interacted.isTalkable == false:
		return #i saw this in a reel. dead ass.
	if menu_open == true:
		return
	
	var dialLen = len(interacted.Dialogue)
	talking = true
	battleUI.battle_options.visible = false
	battleUI.explanation_box.visible = true
	battleUI.visible = true
	
	if dialCounter < dialLen:
		battleUI.explanation_box.get_child(0).text = interacted.Dialogue[dialCounter]
		dialCounter += 1
	else:
		dialCounter = 0
		battleUI.visible = false
		battleUI.battle_options.visible = true
		battleUI.explanation_box.visible = false
		talking = false
		

#fight Started
func _on_area_2d_body_entered(body: Node2D) -> void:
	enemy = body.group
	enemyNum = enemy.enemyNum
	anim_playing = true
	over_world = false
	fightStarted = true
	
	animated_sprite_2d.visible = false
	Fanimated_sprite_2d.visible = true
	Fanimated_sprite_2d.play("ready...")
	battle_scene.play("appear")
	enemy.children[0].battle_music.play()
	
	#turn_order.append(enemy.children[0])
	#if len(enemy.children) >= 2:
		#turn_order.append(enemy.children[1])
	#if len(enemy.children) >= 3:
		#turn_order.append(enemy.children[2])

func fight_ended():
	print("You wob!")
	fighting = false
	over_world = true
	battle_scene.play("wanish")
	Fanimated_sprite_2d.play("ready...")
	fightEnded = true
	battleUI.visible = false
	battleUI.explanation_box.visible = false
	enemy.children[0].battle_music.stop()
	enemy.queue_free()
	EnemyTurn = false
	MyTurn = true
	enemy = null
	battleUI.battle_options.visible = true
	battleUI.spell_UI.visible = false
	anim_playing = false

#Fight start/end anims finished
func _on_f_animated_sprite_2d_animation_finished() -> void:
	if fightStarted == true:
		anim_playing = false
		Fanimated_sprite_2d.play("Fight!")
		Fanimated_sprite_2d.position = battlePos
		enemy.position = camera_2d.global_position + enemyPos1
		if enemyNum >= 2:
			enemy.children[1].position = enemyPos2
		if enemyNum >= 3:
			enemy.children[2].position = enemyPos3
		fighting = true
		battleUI.visible = true
		battleUI.battle_options.visible = true
		fightStarted = false
	if fightEnded == true:
		Fanimated_sprite_2d.visible = false
		animated_sprite_2d.visible = true
		fightEnded = false

func fightMyTurn():
	
	#using a spell
	if battleUI.spell_chosen == true:
		if MANA >= int(battleUI.active_spell_cost):
			battleUI.explanation_box.visible = true
			battleUI.explanation_box.get_child(0).text = "Choose a target"
			battleUI.spell_UI.visible = false
			for i in len(enemy.children):
				enemy.children[i - 1].target_button.visible = true
			target_button.visible = true
			targetCheck()
		else:
			print("not enough MANA")
			battleUI.spell_chosen = false
	
	if battleUI.focused == true:
		if MANA < MAX_MANA or HP < MAX_HP:
			MANA += 20
			if MANA > MAX_MANA:
				MANA = MAX_MANA
			HP += 20
			if HP > MAX_HP:
				HP = MAX_HP
			RAW_DMG = 0
			RAW_TYPE = []
			print("mana: " , MANA)
			MyTurn = false
			EnemyTurn = true
			print("i too")
			battleUI.focused = false
		else:
			print("You are good")
			battleUI.focused = false#activate after dialogue

func fightEnemyTurn():
	
	if anim_playing == false:
		if enemyNum >= 1 and enemy.children[0].HP > 0:
			enemy.RAW_TYPE = enemy.children[0].RAW_TYPE
			resCalc()
			HP = HP - floor( (enemy.RAW_DMG1 * 100) / RESISTANCE )
			print("health: ", HP)
		
		if enemyNum >= 2 and enemy.children[1].HP > 0:
			enemy.RAW_TYPE = enemy.children[1].RAW_TYPE
			resCalc()
			HP = HP - floor( (enemy.RAW_DMG2 * 100) / RESISTANCE )
			print("health: ", HP)
		
		if enemyNum >= 3 and enemy.children[2].HP > 0:
			enemy.RAW_TYPE = enemy.children[2].RAW_TYPE
			resCalc()
			HP = HP - floor( (enemy.RAW_DMG3 * 100) / RESISTANCE )
			print("health: ", HP)
	
	if HP <= 0:
		get_tree().quit()
	
	anim_playing = true
	battleUI.explanation_box.get_child(0).text = str(name, " used ", chosenSpell)
	
	_spell_explanation()
	
	#EnemyTurn = false
	#MyTurn = true

#Changing the battle system
#func turnOrder():
	##plan is to put everyone in the battle in a list
	##and then start everyone's functions based on their speed stat or sum
	##It'll play every function ONCE and it will be organized hopefully
	#print(turn_order)
	#

func animPlaying(): #cant open menus
	pass
	#if using_spell == true:
		#stop every input except space
	#if doas.animDone == true:
		#EnemyTurn = true
		#doas.animDone = false
	#if 


func menuOpen():
	if menu_open == false:
		if fighting == true:
			for i in len(enemy.children):
				enemy.children[i - 1].target_button.disabled = true
		over_world = false
		escape_menu.visible = true
		menu_open = true
	else:
		escape_menu.visible = false
		if fighting == true:
			for i in len(enemy.children):
				enemy.children[i - 1].target_button.disabled = false
		if fighting == false:
			over_world = true
		menu_open = false


func resCalc():
	var type1
	var type2
	var type3
	
	
	if enemy.RAW_TYPE == []:
		pass
	else:
		if enemy.RAW_TYPE == []:
			enemy.RAW_TYPE = ["Null"]
		if enemy.RAW_TYPE[0] == "Null":
			type1 = nullRes
		elif enemy.RAW_TYPE[0] == "Fire":
			type1 = fireRes
		elif enemy.RAW_TYPE[0] == "Lightning":
			type1 = elecRes
		elif enemy.RAW_TYPE[0] == "Ice":
			type1 = iceRes
		elif enemy.RAW_TYPE[0] == "Water":
			type1 = watRes
		elif enemy.RAW_TYPE[0] == "Nature":
			type1 = natuRes
		elif enemy.RAW_TYPE[0] == "Air":
			type1 = airRes
		elif enemy.RAW_TYPE[0] == "Death":
			type1 = deathRes
		elif enemy.RAW_TYPE[0] == "Holy":
			type1 = holyRes
		elif enemy.RAW_TYPE[0] == "Space":
			type1 = spaceRes
		elif enemy.RAW_TYPE[0] == "Techno":
			type1 = techRes
		elif enemy.RAW_TYPE[0] == "Dragon":
			type1 = dragRes
		elif enemy.RAW_TYPE[0] == "Physical":
			type1 = physRes
	
	if len(enemy.RAW_TYPE) >= 2:
		if enemy.RAW_TYPE[1] == "Null":
			type2 = nullRes
		elif enemy.RAW_TYPE[1] == "Fire":
			type2 = fireRes
		elif enemy.RAW_TYPE[1] == "Lightning":
			type2 = elecRes
		elif enemy.RAW_TYPE[1] == "Ice":
			type2 = iceRes
		elif enemy.RAW_TYPE[1] == "Water":
			type2 = watRes
		elif enemy.RAW_TYPE[1] == "Nature":
			type2 = natuRes
		elif enemy.RAW_TYPE[1] == "Air":
			type2 = airRes
		elif enemy.RAW_TYPE[1] == "Death":
			type2 = deathRes
		elif enemy.RAW_TYPE[1] == "Holy":
			type2 = holyRes
		elif enemy.RAW_TYPE[1] == "Space":
			type2 = spaceRes
		elif enemy.RAW_TYPE[1] == "Techno":
			type2 = techRes
		elif enemy.RAW_TYPE[1] == "Dragon":
			type2 = dragRes
		elif enemy.RAW_TYPE[1] == "Physical":
			type2 = physRes
	
	if len(enemy.RAW_TYPE) >= 3:
		if enemy.RAW_TYPE[2] == "Null":
			type3 = nullRes
		elif enemy.RAW_TYPE[2] == "Fire":
			type3 = fireRes
		elif enemy.RAW_TYPE[2] == "Lightning":
			type3 = elecRes
		elif enemy.RAW_TYPE[2] == "Ice":
			type3 = iceRes
		elif enemy.RAW_TYPE[2] == "Water":
			type3 = watRes
		elif enemy.RAW_TYPE[2] == "Nature":
			type3 = natuRes
		elif enemy.RAW_TYPE[2] == "Air":
			type3 = airRes
		elif enemy.RAW_TYPE[2] == "Death":
			type3 = deathRes
		elif enemy.RAW_TYPE[2] == "Holy":
			type3 = holyRes
		elif enemy.RAW_TYPE[2] == "Space":
			type3 = spaceRes
		elif enemy.RAW_TYPE[2] == "Techno":
			type3 = techRes
		elif enemy.RAW_TYPE[2] == "Dragon":
			type3 = dragRes
		elif enemy.RAW_TYPE[2] == "Physical":
			type3 = physRes
	
	if len(enemy.RAW_TYPE) == 1:
		RESISTANCE = type1
	elif len(enemy.RAW_TYPE) == 2:
		RESISTANCE = (type1 + type2) / 2
	elif len(enemy.RAW_TYPE) == 3:
		RESISTANCE = (type1 + type2 + type3) / 3


func effectCheck():
	if "heal" in doas.DoAS.get(chosenSpell).get("effect"):
		RAW_DMG = -RAW_DMG
	if "multi5" in doas.DoAS.get(chosenSpell).get("effect"):
		doas.multi = 5 #redo this after anims


func targetCheck():
	if target == null:
		return
	
	if target != null:
		RAW_DMG = int(battleUI.active_spell_power) * ATK/100
		RAW_TYPE = battleUI.active_spell_type
		effectCheck()
		MANA = MANA - int(battleUI.active_spell_cost)
		print("mana: " , MANA)
		if target == self:
			resCalc()
			HP = HP - ( (RAW_DMG * 100) / RESISTANCE )
			if HP <= 0:
				get_tree().quit()
			target = null
		battleUI.active_spell_power = 0
		battleUI.active_spell_cost = 0
		battleUI.active_spell_type = "Null"
		MyTurn = false
		EnemyTurn = true
		battleUI.spell_chosen = false
		target_button.visible = false
		for i in len(enemy.children):
			enemy.children[i - 1].target_button.visible = false

func _spell_explanation():
	
	if Input.is_action_just_pressed("ui_accept"):
		battleUI.battle_options.visible = true
		battleUI.explanation_box.visible = false
		EnemyTurn = false
		MyTurn = true
		anim_playing = false


func _on_target_button_button_up() -> void:
	target = self




#a
