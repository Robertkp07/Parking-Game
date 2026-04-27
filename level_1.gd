extends CharacterBody2D

# Movement
var acceleration = 600
var max_speed = 300
var friction = 400
var rotation_speed = 2.5

var speed = 0
var can_move = true


func _physics_process(delta):

	# Stop hvis man har parkeret eller crashet
	if not can_move:
		velocity = Vector2.ZERO
		move_and_slide()
		return

	# Accelerate
	if Input.is_action_pressed("ui_up"):
		speed += acceleration * delta
	elif Input.is_action_pressed("ui_down"):
		speed -= acceleration * delta
	else:
		speed = move_toward(speed, 0, friction * delta)

	speed = clamp(speed, -150, max_speed)

	# Turn kun når bilen bevæger sig
	if speed != 0:
		if Input.is_action_pressed("ui_left"):
			rotation -= rotation_speed * delta * sign(speed)

		if Input.is_action_pressed("ui_right"):
			rotation += rotation_speed * delta * sign(speed)

	# Bevæg bilen
	velocity = Vector2(speed, 0).rotated(rotation)
	move_and_slide()

	# 💥 Tjek collision (crash)
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		
		if collision.get_collider() is StaticBody2D:
			crash()


# 💥 Crash funktion
func crash():
	if not can_move:
		return
		
	can_move = false
	speed = 0
	velocity = Vector2.ZERO
	
	print("CRASH!")
	
	get_tree().call_group("ui", "show_crash_menu")
