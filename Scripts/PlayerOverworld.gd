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

#Player RPG stats
var KnownSpells = []
var EquippedSpells = []

var MAX_HP = 100
var HP = 100
var ATK = 100.0 #spell power
var MAX_MANA = 100
var MANA = 100

#50 means 2x, 150 means 0.66x. be carefull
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

#effects and status
var multi = 1
var stunned = false
var statusEffects = {}
#effects and status
#player RPG stats

#Temps for battle calculations
var active_spell_power = 0
var active_spell_cost = 0
var active_spell_type = []
var active_spell_effect = ""
var active_spell_anim = ""
var RAW_DMG = 0 #damage after player buff/stat calcs
var RAW_TYPE = [] #we need this cause active_spell_type resets
var RESISTANCE = 100.0
var chosenSpell
var spell_chosen = false
var enemy = null #the enemy you hit in ow, main enemy
var enemyNum = 0 #
var target

#Overworld stats
var SPEED = 500 #Overworld speed

#Overworld temp variables
var fightStarted = false #fighting just started/fighting start anim
var fightEnded = false #fight just ended
var fighting = false #when battle ui is visible
var direction = "right" #overworld looking dir
var directionX
var directionY
var interacted = null #what raycast hits
var dialCounter = 0 #which line of npc dialogue are u in
var using_spell = false #a spell anim is active
var over_world = true
var anim_playing = false
var menu_open = false
var talking = false

#constants
const battlePos = Vector2(-325, -90)
const enemyPos1 = Vector2(300, -100)
const enemyPos2 = Vector2(-150, -150)
const enemyPos3 = Vector2(150, 150)

func _ready() -> void:
	KnownSpells = doas.LoAS
	EquippedSpells = [doas.LoAS[29],doas.LoAS[6],doas.LoAS[0],doas.LoAS[24],doas.LoAS[3]]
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
	if "isTalkable" not in interacted:
		return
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

func _spell_explanation():
	
	if Input.is_action_just_pressed("ui_accept"):
		battleUI.battle_options.visible = true
		battleUI.explanation_box.visible = false
		anim_playing = false
		chosenSpell = null


func _on_target_button_button_up() -> void:
	target = self




#a
