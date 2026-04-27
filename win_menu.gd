extends Control

@onready var next_button = $Panel/VBoxContainer/NextLevelButton

func _ready():
	add_to_group("ui")
	hide()

func show_win_menu():
	show()

	var current_scene = get_tree().current_scene.scene_file_path

	if current_scene == "res://level_3.tscn":
		next_button.hide()
	else:
		next_button.show()

func _on_next_level_pressed():
	var current_scene = get_tree().current_scene.scene_file_path

	if current_scene == "res://level_1.tscn":
		get_tree().change_scene_to_file("res://level_2.tscn")

	elif current_scene == "res://level_2.tscn":
		get_tree().change_scene_to_file("res://level_3.tscn")

func _on_main_menu_pressed():
	var current_scene = get_tree().current_scene.scene_file_path

	if current_scene == "res://level_3.tscn":
		ScoreManager.save_score()

	get_tree().change_scene_to_file("res://main_menu.tscn")
