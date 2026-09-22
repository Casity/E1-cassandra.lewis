class_name Cannon extends Node2D

signal game_lost

@export var balls_left := 5

var power := 500.0
var max_power := 1500
var min_power : = 300
var angle := -TAU/8
var max_angle := -TAU/4 
var min_angle := 0
var converted_angle = rad_to_deg(angle)*-1
var can_fire = true
var result : = "You Win!"


func get_num_of_balls(balls):
	balls = balls - 1
	return balls


func _physics_process(_delta: float) -> void:
	if Input.is_action_pressed("angleUp"):
		angle -= 0.01
		converted_angle =rad_to_deg(angle)*-1
		if angle <= max_angle:
			angle = max_angle 
			converted_angle = 90
	if Input.is_action_pressed("angleDown"):
		angle += 0.01
		converted_angle =rad_to_deg(angle) * -1
		if angle >= min_angle: 
			angle = min_angle 
			converted_angle = 0
	if Input.is_action_pressed("subPower"):
		power += -5
		if power <= min_power:
			power = min_power
	if Input.is_action_pressed("addPower"):
		power += 5
		if power >= max_power:
			power = max_power
	if Input.is_action_just_pressed("fire"):
		if can_fire == true:
			balls_left = get_num_of_balls(balls_left)
			if balls_left < 0:
				can_fire = false
			else: 
				fire()
	if can_fire == true:
		if balls_left == 0:
			can_fire = false
			%Timer.start()


func _on_ball_stoped():
	can_fire = true


func fire():
	var ball : RigidBody2D = preload("res://projectile/ball.tscn").instantiate()
	add_sibling(ball)
	$AudioStreamPlayer.play()
	ball.ball_stoped.connect(_on_ball_stoped)
	ball.global_position = %ball_spawn.global_position
	ball.apply_impulse(Vector2(1,0).rotated(angle) * power)
	can_fire = false


func _on_timer_timeout() -> void:
	result = "You Lose!"
	game_lost.emit()
	get_tree().paused = false
