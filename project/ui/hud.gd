extends Control
@export var ball_scene : PackedScene

# Called when the node enters the scene tree for the first time.


@export var cannon : Node


func _process(_delta: float) -> void:
	%power.text = "Power: %d" % cannon.power
	%balls_left.text = "Balls Left: %d" %cannon.balls_left
	%angle.text = "Angle: %.2f" %cannon.converted_angle
