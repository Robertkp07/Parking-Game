extends Area2D

var finished = false
var car_inside = false
var timer = 0.0
var required_time = 2.0

var current_car = null


func _on_body_entered(body):
	if body is CharacterBody2D:
		car_inside = true
		current_car = body
		timer = 0.0


func _on_body_exited(body):
	if body is CharacterBody2D:
		car_inside = false
		current_car = null
		timer = 0.0


func _process(delta):
	if finished:
		return

	if car_inside and current_car != null:
		if current_car.velocity.length() < 10:
			timer += delta
			
			if timer >= required_time:
				win(current_car)   # 👈 her kalder du den
		else:
			timer = 0.0


# 👇 DEN SKAL STÅ HER (nederst i scriptet)
func win(body):
	finished = true
	
	body.velocity = Vector2.ZERO
	body.set_physics_process(false)

	var ui_nodes = get_tree().get_nodes_in_group("ui")
	for node in ui_nodes:
		if "score" in node:
			ScoreManager.add_score(node.score)

	get_tree().call_group("ui", "stop_timer")
	get_tree().call_group("ui", "show_win_menu")
