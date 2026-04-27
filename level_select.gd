extends Control

func _on_level1_pressed():
	get_tree().change_scene_to_file("res://level_1.tscn")
	
func _on_level2_pressed():
	get_tree().change_scene_to_file("res://level_2.tscn")
	
func _on_level3_pressed():
	get_tree().change_scene_to_file("res://level_3.tscn")

func _on_back_pressed():
	get_tree().change_scene_to_file("res://main_menu.tscn")

func _on_level_1_pressed() -> void:
	get_tree().change_scene_to_file("res://level_1.tscn")


func _on_level_2_pressed() -> void:
	get_tree().change_scene_to_file("res://level_2.tscn")

func _on_level_3_pressed() -> void:
	get_tree().change_scene_to_file("res://level_3.tscn")
