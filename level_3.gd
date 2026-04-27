extends Node2D

func _ready():
	
	var current_scene = get_tree().current_scene.scene_file_path
	
	if current_scene == "res://scenes/level3.tscn":
		$Panel/VBoxContainer/NextLevelButton.hide()


func _on_parkingspot_body_entered(_body):
	pass # Replace with function body.
