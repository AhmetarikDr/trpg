extends Node2D

@onready var player: CharacterBody2D = $"../Player"

var turn = 1
var playerTurn = true
#var enemyTurn = false
var enemies
var enemyList = []
var enemy1
var enemy2
var enemy3
var MyTurn = true
var EnemyTurn = false
var understood = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	#Getting the enemy
	if player.enemy != null:
		enemies = player.enemy
		if enemies.enemyNum >= 1:
			enemy1 = enemies.children[0]
		if enemies.enemyNum >= 2:
			enemy2 = enemies.children[1]
		if enemies.enemyNum >= 3:
			enemy3 = enemies.children[2]
			
	
	if player.fighting == true:
		Battle(player, enemies) #player should be changed to include any possible allys
		

func Battle(player, enemies): #rewrite everything, you suck
	
	#stuff only happening in player side
	if MyTurn == true: 
		#user chooses a spell and target
		#only runs after player pressed a spell button
		if player.spell_chosen == true:
			if player.MANA >= int(player.active_spell_cost):
				if player.chosenSpell == "Focus": #will be changed
					player.target = player
				else:
					for i in len(enemies.children):
						enemies.children[i - 1].target_button.visible = true
					player.target_button.visible = true
				player.battleUI.explanation_box.visible = true
				player.battleUI.explanation_box.get_child(0).text = "Choose a target"
				player.battleUI.spell_UI.visible = false
				player.battleUI.battle_options.visible = false
				player.spell_chosen = false
			else:
				print("not enough MANA")
				player.spell_chosen = false
				return #hopefully stops the code
		
		#runs between choosing a spell and a target
		if player.target == null:
			return
	
		#runs after choosing a target
		if player.target != null:
			#target buttons disappear
			player.target_button.visible = false
			for i in len(enemies.children):
				enemies.children[i - 1].target_button.visible = false
			
			#sets raw_dmg n shi i am tired
			Attack(player)
			
			#spell anims and sound effects
			player.battleUI.explanation_box.get_child(0).text = str(player.name, " used ", player.chosenSpell)
			
			#target takes damage
			TakeDamage(player, player.target)
			
			#Stuff like poison damage happens here
			#
			
		#Check if anyone died
		if player.HP <= 0:
			get_tree().quit()
		if enemies.enemyNum >= 1:
			if enemy1.HP <= 0: #Idk how to do it simpler
				#enemy1.Die()
				enemy1.animated_sprite_2d.play("dead")
				enemy1.target_button.disabled = true
				enemy1.dead = true
		if enemies.enemyNum >= 2:
			if enemy2.HP <= 0: #Idk how to do it simpler
				#enemy2.Die()
				enemy2.animated_sprite_2d.play("dead")
				enemy2.target_button.disabled = true
				enemy2.dead = true
		if enemies.enemyNum >= 3:
			if enemy3.HP <= 0: #Idk how to do it simpler
				#enemy3.Die()
				enemy3.animated_sprite_2d.play("dead")
				enemy3.target_button.disabled = true
				enemy3.dead = true
		
		#finish the battle if all dead (win)
		if enemies.enemyNum == 1:
			if enemy1.dead == true:
				player.fight_ended()
				player.fighting = false
				return
		if enemies.enemyNum == 2:
			if enemy1.dead == true and enemy2.dead == true:
				player.fight_ended()
				player.fighting = false
				return
		if enemies.enemyNum == 3:
			if enemy1.dead == true and enemy2.dead == true and enemy3.dead == true:
				player.fight_ended()
				player.fighting = false
				return
		
		#let the player read
		#if Input.is_action_just_pressed("ui_accept"):
			#understood = true
		
		#if understood == false:
			#return
		#else:
			#player.battleUI.battle_options.visible = true
			#player.battleUI.explanation_box.visible = false
			#player.anim_playing = false
			#MyTurn = true
			#EnemyTurn = false
		#understood = false
		
		MyTurn = false
		#EnemyTurn = true
	
	#let the player read
	if Input.is_action_just_pressed("ui_accept"):
			understood = true
	if understood == false:
			return
	else:
		player.battleUI.battle_options.visible = true
		player.battleUI.explanation_box.visible = false
		player.anim_playing = false
			#MyTurn = true
		understood = false
		EnemyTurn = true
	
		
	#Only enemy side
	if EnemyTurn == true: #enemy stuff
		
		if enemy1.dead != true:
			enemy1.ChooseTarget()
			enemy1.ChooseAttack()
			Attack(enemy1)
		
		if enemy2.dead != true:
			enemy2.ChooseTarget()
			enemy2.ChooseAttack()
			Attack(enemy2)
		
		if enemy3.dead != true:
			enemy3.ChooseTarget()
			enemy3.ChooseAttack()
			Attack(enemy3)
		
		if enemy1.target != null:
			#attack anims. Might need a new for loop for this
			#enemy.target takes damage
			print(enemy1.name, " used ", enemy1.chosenSpell)
			TakeDamage(enemy1, player)
		
		#if Input.is_action_just_pressed("ui_accept"):
			#understood = true
		#if understood == false:
			#return
		#else:
			#understood = false
		
		if enemy2.target != null:
			#attack anims. Might need a new for loop for this
			#enemy.target takes damage
			print(enemy2.name, " used ", enemy2.chosenSpell)
			TakeDamage(enemy2, player)
		
		#if Input.is_action_just_pressed("ui_accept"):
			#understood = true
		#if understood == false:
			#return
		#else:
			#understood = false
		
		
		if enemy3.target != null:
			#attack anims. Might need a new for loop for this
			#enemy.target takes damage
			print(enemy3.name, " used ", enemy3.chosenSpell)
			TakeDamage(enemy3, player)
		
		#if Input.is_action_just_pressed("ui_accept"):
			#understood = true
		#if understood == false:
			#return
		#else:
			#understood = false
		
		
		#checks if anyone died
		#Check if anyone died
		if player.HP <= 0:
			get_tree().quit()
		if enemies.enemyNum >= 1:
			if enemy1.HP <= 0: #Idk how to do it simpler
				#enemy1.Die()
				enemy1.animated_sprite_2d.play("dead")
				enemy1.target_button.disabled = true
				enemy1.dead = true
		if enemies.enemyNum >= 2:
			if enemy2.HP <= 0: #Idk how to do it simpler
				#enemy2.Die()
				enemy2.animated_sprite_2d.play("dead")
				enemy2.target_button.disabled = true
				enemy2.dead = true
		if enemies.enemyNum >= 3:
			if enemy3.HP <= 0: #Idk how to do it simpler
				#enemy3.Die()
				enemy3.animated_sprite_2d.play("dead")
				enemy3.target_button.disabled = true
				enemy3.dead = true
		
		#finish the battle if all dead (win)
		if enemies.enemyNum == 1:
			if enemy1.dead == true:
				player.fight_ended()
				player.fighting = false
				return
		if enemies.enemyNum == 2:
			if enemy1.dead == true and enemy2.dead == true:
				player.fight_ended()
				player.fighting = false
				return
		if enemies.enemyNum == 3:
			if enemy1.dead == true and enemy2.dead == true and enemy3.dead == true:
				player.fight_ended()
				player.fighting = false
				return
		
		EnemyTurn = false
		MyTurn = true
	
	#repeat, turn++
	turn += 1

func Understood():
	if Input.is_action_just_pressed("ui_accept"):
			understood = true
	if understood == false:
			return

func Attack(user): #you need to add active_... to enemy
	user.RAW_DMG = player.doas.DoAS.get(user.chosenSpell).get("power") * (user.ATK / 100)
	#if else based on mana limit on enemies
	if user == player:
		user.MANA = user.MANA - player.doas.DoAS.get(user.chosenSpell).get("cost")
	user.RAW_TYPE = player.doas.DoAS.get(user.chosenSpell).get("type")
	effectCheck(user)
	#statusCheck(user)
	if user.stunned == true:
		user.RAW_DMG = 0
		user.RAW_TYPE = []

func TakeDamage(attacker, target):
	for i in attacker.multi:
		resCalc(attacker, target)
		target.HP = target.HP - floor( (attacker.RAW_DMG * 100) / target.RESISTANCE )
		if target.HP < 0:
			target.HP = 0
		if target.HP > target.MAX_HP:
			target.HP = target.MAX_HP
		if "healmana" in player.doas.DoAS.get(attacker.chosenSpell).get("effect"):
			target.MANA += 20
			if target.MAX_MANA < target.MANA:
				target.MANA = target.MAX_MANA
		statusCheck(target)
	attacker.target = null
	attacker.chosenSpell = null
	

func effectCheck(user):
	if "heal" in player.doas.DoAS.get(user.chosenSpell).get("effect"):
		user.RAW_DMG = -user.RAW_DMG
	if "multi5" in player.doas.DoAS.get(user.chosenSpell).get("effect"):
		user.multi = 5 #redo this after anims
	else:
		user.multi = 1
	if "stun100" in player.doas.DoAS.get(user.chosenSpell).get("effect"):
		user.target.stunned = true
	if "green" in player.doas.DoAS.get(user.chosenSpell).get("effect"):
		user.target.statusEffects.set("green",1)

func statusCheck(user):
	if "green" in user.statusEffects.keys():
		var statusValue = user.statusEffects.get("green")
		#status procs, value decreases
		user.HP += 5 #example use
		statusValue -= 1
		if statusValue == 0:
			user.statusEffects.erase("green") #shit like that
		

func resCalc(attacker, resister):
	var type1
	var type2
	var type3
	
	
	if attacker.RAW_TYPE == []:
		pass
	else:
		if attacker.RAW_TYPE == []:
			attacker.RAW_TYPE = ["Null"]
		if attacker.RAW_TYPE[0] == "Null":
			type1 = resister.nullRes
		elif attacker.RAW_TYPE[0] == "Fire":
			type1 = resister.fireRes
		elif attacker.RAW_TYPE[0] == "Lightning":
			type1 = resister.elecRes
		elif attacker.RAW_TYPE[0] == "Ice":
			type1 = resister.iceRes
		elif attacker.RAW_TYPE[0] == "Water":
			type1 = resister.watRes
		elif attacker.RAW_TYPE[0] == "Nature":
			type1 = resister.natuRes
		elif attacker.RAW_TYPE[0] == "Air":
			type1 = resister.airRes
		elif attacker.RAW_TYPE[0] == "Death":
			type1 = resister.deathRes
		elif attacker.RAW_TYPE[0] == "Holy":
			type1 = resister.holyRes
		elif attacker.RAW_TYPE[0] == "Space":
			type1 = resister.spaceRes
		elif attacker.RAW_TYPE[0] == "Techno":
			type1 = resister.techRes
		elif attacker.RAW_TYPE[0] == "Dragon":
			type1 = resister.dragRes
		elif attacker.RAW_TYPE[0] == "Physical":
			type1 = resister.physRes
	
	if len(attacker.RAW_TYPE) >= 2:
		if attacker.RAW_TYPE[1] == "Null":
			type2 = resister.nullRes
		elif attacker.RAW_TYPE[1] == "Fire":
			type2 = resister.fireRes
		elif attacker.RAW_TYPE[1] == "Lightning":
			type2 = resister.elecRes
		elif attacker.RAW_TYPE[1] == "Ice":
			type2 = resister.iceRes
		elif attacker.RAW_TYPE[1] == "Water":
			type2 = resister.watRes
		elif attacker.RAW_TYPE[1] == "Nature":
			type2 = resister.natuRes
		elif attacker.RAW_TYPE[1] == "Air":
			type2 = resister.airRes
		elif attacker.RAW_TYPE[1] == "Death":
			type2 = resister.deathRes
		elif attacker.RAW_TYPE[1] == "Holy":
			type2 = resister.holyRes
		elif attacker.RAW_TYPE[1] == "Space":
			type2 = resister.spaceRes
		elif attacker.RAW_TYPE[1] == "Techno":
			type2 = resister.techRes
		elif attacker.RAW_TYPE[1] == "Dragon":
			type2 = resister.dragRes
		elif attacker.RAW_TYPE[1] == "Physical":
			type2 = resister.physRes
	
	if len(attacker.RAW_TYPE) >= 3:
		if attacker.RAW_TYPE[2] == "Null":
			type3 = resister.nullRes
		elif attacker.RAW_TYPE[2] == "Fire":
			type3 = resister.fireRes
		elif attacker.RAW_TYPE[2] == "Lightning":
			type3 = resister.elecRes
		elif attacker.RAW_TYPE[2] == "Ice":
			type3 = resister.iceRes
		elif attacker.RAW_TYPE[2] == "Water":
			type3 = resister.watRes
		elif attacker.RAW_TYPE[2] == "Nature":
			type3 = resister.natuRes
		elif attacker.RAW_TYPE[2] == "Air":
			type3 = resister.airRes
		elif attacker.RAW_TYPE[2] == "Death":
			type3 = resister.deathRes
		elif attacker.RAW_TYPE[2] == "Holy":
			type3 = resister.holyRes
		elif attacker.RAW_TYPE[2] == "Space":
			type3 = resister.spaceRes
		elif attacker.RAW_TYPE[2] == "Techno":
			type3 = resister.techRes
		elif attacker.RAW_TYPE[2] == "Dragon":
			type3 = resister.dragRes
		elif attacker.RAW_TYPE[2] == "Physical":
			type3 = resister.physRes
	
	if len(attacker.RAW_TYPE) == 1:
		resister.RESISTANCE = type1
	elif len(attacker.RAW_TYPE) == 2:
		resister.RESISTANCE = (type1 + type2) / 2
	elif len(attacker.RAW_TYPE) == 3:
		resister.RESISTANCE = (type1 + type2 + type3) / 3
