extends Control

@onready var battle_options: HBoxContainer = $VBoxContainer/BattleOptions
@onready var spell_UI: GridContainer = $VBoxContainer/GridContainer
@onready var explanation_box: TextureRect = $VBoxContainer/ExplanationBox
@onready var spell_scroll_1: TextureButton = $VBoxContainer/GridContainer/SpellScroll1
@onready var spell_scroll_2: TextureButton = $VBoxContainer/GridContainer/SpellScroll2
@onready var spell_scroll_3: TextureButton = $VBoxContainer/GridContainer/SpellScroll3
@onready var spell_scroll_4: TextureButton = $VBoxContainer/GridContainer/SpellScroll4
@onready var spell_scroll_5: TextureButton = $VBoxContainer/GridContainer/SpellScroll5
@onready var turn_back: TextureButton = $VBoxContainer/GridContainer/TurnBack
@onready var more_spells: TextureButton = $VBoxContainer/GridContainer/MoreSpells
@onready var player: CharacterBody2D = $".."
@onready var doas: Node = $"../DictionaryOfAllSpells"
@onready var player_bar_name_1: Label = $VBoxContainer/BattleOptions/PlayerHealthBars/Vbox/PlayerBars/HealthBarName1
@onready var player_hp_bar_1: TextureProgressBar = $VBoxContainer/BattleOptions/PlayerHealthBars/Vbox/PlayerBars/PlayerHealthBar1
@onready var player_mp_bar_1: TextureProgressBar = $VBoxContainer/BattleOptions/PlayerHealthBars/Vbox/PlayerBars/PlayerMPBar1

var scroll1
var scroll2
var scroll3
var scroll4
var scroll5

func _ready() -> void:
	player_bar_name_1.text = player.name

func _process(delta: float) -> void:
	
	player_hp_bar_1.max_value = player.MAX_HP
	player_hp_bar_1.value = player.HP
	player_hp_bar_1.get_child(0).text = str("HP: ", player.MAX_HP, " / ", player.HP)
	player_mp_bar_1.max_value = player.MAX_MANA
	player_mp_bar_1.value = player.MANA
	player_mp_bar_1.get_child(0).text = str("MP: ", player.MAX_MANA, " / ", player.MANA)
	
	if player.fightStarted == true:
		if len(player.EquippedSpells) >= 1:
			spell_scroll_1.visible = true
			spell_scroll_2.visible = false
			spell_scroll_3.visible = false
			spell_scroll_4.visible = false
			spell_scroll_5.visible = false
			
			scroll1 = spell_scroll_1.get_child(0).get_children()
			scroll1[0].text = player.EquippedSpells[0]
			scroll1[1].text = str("Power: " , doas.DoAS.get(player.EquippedSpells[0]).get("power"))
			scroll1[2].text = str("Cost: " , doas.DoAS.get(player.EquippedSpells[0]).get("cost"))
			for i in len(doas.DoAS.get(player.EquippedSpells[0]).get("type")):
				if i == 0:
					scroll1[3].text = "Type:"
				scroll1[3].text = scroll1[3].text + str(" ") + str(doas.DoAS.get(player.EquippedSpells[0]).get("type")[i])
			for i in len(doas.DoAS.get(player.EquippedSpells[0]).get("effect")):
				if i == 0:
					scroll1[4].text = "Effects:"
				scroll1[4].text = scroll1[4].text + str(" ") + str(doas.DoAS.get(player.EquippedSpells[0]).get("effect")[i])
			if len(doas.DoAS.get(player.EquippedSpells[0]).get("effect")) == 0:
				scroll1[4].text = "No effects"
			
		if len(player.EquippedSpells) >= 2:
			spell_scroll_2.visible = true
			spell_scroll_3.visible = false
			spell_scroll_4.visible = false
			spell_scroll_5.visible = false
			
			scroll2 = spell_scroll_2.get_child(0).get_children()
			scroll2[0].text = player.EquippedSpells[1]
			scroll2[1].text = str("Power: " , doas.DoAS.get(player.EquippedSpells[1]).get("power"))
			scroll2[2].text = str("Cost: " , doas.DoAS.get(player.EquippedSpells[1]).get("cost"))
			for i in len(doas.DoAS.get(player.EquippedSpells[1]).get("type")):
				if i == 0:
					scroll2[3].text = "Types:"
				scroll2[3].text = scroll2[3].text + str(" ") + str(doas.DoAS.get(player.EquippedSpells[1]).get("type")[i])
			for i in len(doas.DoAS.get(player.EquippedSpells[1]).get("effect")):
				if i == 0:
					scroll2[4].text = "Effects:"
				scroll2[4].text = scroll2[4].text + str(" ") + str(doas.DoAS.get(player.EquippedSpells[1]).get("effect")[i])
			if len(doas.DoAS.get(player.EquippedSpells[1]).get("effect")) == 0:
				scroll2[4].text = "No effects"
			
		if len(player.EquippedSpells) >= 3:
			spell_scroll_3.visible = true
			spell_scroll_4.visible = false
			spell_scroll_5.visible = false
			
			scroll3 = spell_scroll_3.get_child(0).get_children()
			scroll3[0].text = player.EquippedSpells[2]
			scroll3[1].text = str("Power: " , doas.DoAS.get(player.EquippedSpells[2]).get("power"))
			scroll3[2].text = str("Cost: " , doas.DoAS.get(player.EquippedSpells[2]).get("cost"))
			for i in len(doas.DoAS.get(player.EquippedSpells[2]).get("type")):
				if i == 0:
					scroll3[3].text = "Types:"
				scroll3[3].text = scroll3[3].text + str(" ") + str(doas.DoAS.get(player.EquippedSpells[2]).get("type")[i])
			for i in len(doas.DoAS.get(player.EquippedSpells[2]).get("effect")):
				if i == 0:
					scroll3[4].text = "Effects:"
				scroll3[4].text = scroll3[4].text + str(" ") + str(doas.DoAS.get(player.EquippedSpells[2]).get("effect")[i])
			if len(doas.DoAS.get(player.EquippedSpells[2]).get("effect")) == 0:
				scroll3[4].text = "No effects"
			
		if len(player.EquippedSpells) >= 4:
			spell_scroll_4.visible = true
			spell_scroll_5.visible = false
			
			scroll4 = spell_scroll_4.get_child(0).get_children()
			scroll4[0].text = player.EquippedSpells[3]
			scroll4[1].text = str("Power: " , doas.DoAS.get(player.EquippedSpells[3]).get("power"))
			scroll4[2].text = str("Cost: " , doas.DoAS.get(player.EquippedSpells[3]).get("cost"))
			for i in len(doas.DoAS.get(player.EquippedSpells[3]).get("type")):
				if i == 0:
					scroll4[3].text = "Types:"
				scroll4[3].text = scroll4[3].text + str(" ") + str(doas.DoAS.get(player.EquippedSpells[3]).get("type")[i])
			for i in len(doas.DoAS.get(player.EquippedSpells[3]).get("effect")):
				if i == 0:
					scroll4[4].text = "Effects:"
				scroll4[4].text = scroll4[4].text + str(" ") + str(doas.DoAS.get(player.EquippedSpells[3]).get("effect")[i])
			if len(doas.DoAS.get(player.EquippedSpells[3]).get("effect")) == 0:
				scroll4[4].text = "No effects"
			
		if len(player.EquippedSpells) == 5:
			spell_scroll_5.visible = true
			
			scroll5 = spell_scroll_5.get_child(0).get_children()
			scroll5[0].text = player.EquippedSpells[4]
			scroll5[1].text = str("Power: " , doas.DoAS.get(player.EquippedSpells[4]).get("power"))
			scroll5[2].text = str("Cost: " , doas.DoAS.get(player.EquippedSpells[4]).get("cost"))
			for i in len(doas.DoAS.get(player.EquippedSpells[4]).get("type")):
				if i == 0:
					scroll5[3].text = "Types:"
				scroll5[3].text = scroll5[3].text + str(" ") + str(doas.DoAS.get(player.EquippedSpells[4]).get("type")[i])
			for i in len(doas.DoAS.get(player.EquippedSpells[4]).get("effect")):
				if i == 0:
					scroll5[4].text = "Effects:"
				scroll5[4].text = scroll5[4].text + str(" ") + str(doas.DoAS.get(player.EquippedSpells[4]).get("effect")[i])
			if len(doas.DoAS.get(player.EquippedSpells[4]).get("effect")) == 0:
				scroll5[4].text = "No effects"
			

func _on_spell_scroll_1_button_up() -> void:
	player.chosenSpell = player.EquippedSpells[0]
	player.active_spell_power = doas.DoAS.get(player.chosenSpell).get("power")
	player.active_spell_cost = doas.DoAS.get(player.chosenSpell).get("cost")
	player.active_spell_type = doas.DoAS.get(player.chosenSpell).get("type")
	player.spell_chosen = true

func _on_spell_scroll_2_button_up() -> void:
	player.chosenSpell = player.EquippedSpells[1]
	player.active_spell_power = doas.DoAS.get(player.chosenSpell).get("power")
	player.active_spell_cost = doas.DoAS.get(player.chosenSpell).get("cost")
	player.active_spell_type = doas.DoAS.get(player.chosenSpell).get("type")
	player.spell_chosen = true

func _on_spell_scroll_3_button_up() -> void:
	player.chosenSpell = player.EquippedSpells[2]
	player.active_spell_power = doas.DoAS.get(player.chosenSpell).get("power")
	player.active_spell_cost = doas.DoAS.get(player.chosenSpell).get("cost")
	player.active_spell_type = doas.DoAS.get(player.chosenSpell).get("type")
	player.spell_chosen = true

func _on_spell_scroll_4_button_up() -> void:
	player.chosenSpell = player.EquippedSpells[3]
	player.active_spell_power = doas.DoAS.get(player.chosenSpell).get("power")
	player.active_spell_cost = doas.DoAS.get(player.chosenSpell).get("cost")
	player.active_spell_type = doas.DoAS.get(player.chosenSpell).get("type")
	player.spell_chosen = true

func _on_spell_scroll_5_button_up() -> void:
	player.chosenSpell = player.EquippedSpells[4]
	player.active_spell_power = doas.DoAS.get(player.chosenSpell).get("power")
	player.active_spell_cost = doas.DoAS.get(player.chosenSpell).get("cost")
	player.active_spell_type = doas.DoAS.get(player.chosenSpell).get("type")
	player.spell_chosen = true

func _on_battle_option_1_button_up() -> void:
	battle_options.visible = false
	spell_UI.visible = true


func _on_battle_option_3_button_up() -> void: #Focus
	player.chosenSpell = doas.LoAS.get(39)
	player.active_spell_power = doas.DoAS.get(player.chosenSpell).get("power")
	player.active_spell_cost = doas.DoAS.get(player.chosenSpell).get("cost")
	player.active_spell_type = doas.DoAS.get(player.chosenSpell).get("type")
	player.spell_chosen = true

func _on_turn_back_button_up() -> void:
	battle_options.visible = true
	spell_UI.visible = false


#
