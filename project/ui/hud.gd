extends Control

@export var ball_scene : PackedScene
@export var cannon : Node
@export var ball_spawn: Marker2D


func _process(_delta: float) -> void:
	%power.text = "Power: %d" % cannon.power
	%balls_left.text = "Balls Left: %d" %cannon.balls_left
	%angle.text = "Angle: %.2f" %cannon.converted_angle
