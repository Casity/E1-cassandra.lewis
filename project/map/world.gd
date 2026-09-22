extends Node2D

signal game_over

var target_falls := 0


func _get_num_of_targets_fallen(fallen):
	fallen = fallen + 1
	return fallen


func _on_bounds_body_exited(body) -> void:
	if body.is_in_group("balls"):
		body.ball_stoped.emit()
		body.queue_free()
	if body.is_in_group("targets"):
		body.queue_free()
		target_falls= _get_num_of_targets_fallen(target_falls)
		if target_falls == 2:
			_get_game_status()
			get_tree().paused = true


func _get_game_status():
	game_over.emit()


func _on_cannon_game_lost() -> void:
	_get_game_status()
