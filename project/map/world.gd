extends Node2D



func _on_bounds_body_exited(body: Node2D) -> void:
	if body.is_in_group("balls"):
		body.ball_stoped.emit()
		body.queue_free()
