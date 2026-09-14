extends RigidBody2D

var min_movement:= 5 
signal ball_stoped

func _physics_process(_delta: float) -> void:
	if linear_velocity.length() < min_movement:
		ball_stoped.emit()
		queue_free()
		
		

	
	
