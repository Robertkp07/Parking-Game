extends Control

func _ready():
	update_leaderboard()

func update_leaderboard():
	var text = "Top 5 Scores:\n"

	if ScoreManager.leaderboard.size() == 0:
		text += "No scores yet"
	else:
		var place = 1
		for entry in ScoreManager.leaderboard:
			text += str(place) + ". " + entry["name"] + " - " + str(entry["score"]) + "\n"
			place += 1

	$LeaderboardLabel.text = text

func _on_start_game_pressed():
	var player_name_input = $NameInput.text

	if player_name_input == "":
		player_name_input = "Player"

	ScoreManager.set_player_name(player_name_input)
	ScoreManager.reset_score()

	get_tree().change_scene_to_file("res://level_1.tscn")

func _on_levels_pressed():
	get_tree().change_scene_to_file("res://level_select.tscn")

func _on_controls_pressed():
	get_tree().change_scene_to_file("res://controls.tscn")
