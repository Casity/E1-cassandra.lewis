extends RigidBody2D

signal ball_stoped

var min_movement := 5 


func _physics_process(_delta: float) -> void:
	if linear_velocity.length() < min_movement:
		ball_stoped.emit()
		queue_free()
