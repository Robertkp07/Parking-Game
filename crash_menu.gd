extends Control

func _ready():
	add_to_group("ui")
	hide()

func show_crash_menu():
	show()

func _on_retry_pressed():
	get_tree().reload_current_scene()

func _on_main_menu_pressed():
	get_tree().change_scene_to_file("res://main_menu.tscn")
