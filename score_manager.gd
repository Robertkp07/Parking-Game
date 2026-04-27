extends Node

var total_score = 0
var player_name = ""
var leaderboard = []

func add_score(points):
	total_score += points

func reset_score():
	total_score = 0

func set_player_name(new_player_name):
	player_name = new_player_name

func save_score():
	leaderboard.append({
		"name": player_name,
		"score": total_score
	})
	
	leaderboard.sort_custom(_sort_scores)
	
	if leaderboard.size() > 5:
		leaderboard = leaderboard.slice(0, 5)

func _sort_scores(a, b):
	return a["score"] > b["score"]
