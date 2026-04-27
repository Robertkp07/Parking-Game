extends Control

func _ready():
	add_to_group("ui")
	hide()

func show_win_menu():
	show()

func _on_next_level_pressed():
	get_tree().change_scene_to_file("res://scenes/level2.tscn")

func _on_main_menu_pressed():
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
