extends Control

@onready var e_menu_button_1: TextureButton = $VBoxContainer/EMenuButton1
@onready var e_menu_button_2: TextureButton = $VBoxContainer/EMenuButton2
@onready var e_menu_button_3: TextureButton = $VBoxContainer/EMenuButton3
@onready var player: CharacterBody2D = $".."
@onready var battle_ui: Control = $"../BattleUI"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _on_e_menu_button_1_button_up() -> void:
	if player.fighting == true:
		player.battleUI.visible = true
	if player.fighting == false:
		player.over_world = true
		player.menu_open = false
	visible = false


func _on_e_menu_button_3_button_up() -> void:
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")
