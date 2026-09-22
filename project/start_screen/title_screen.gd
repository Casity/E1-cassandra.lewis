extends Control


func _ready() -> void:
	$TitleAnimationPlayer.play("menu_animation")
	AudioPlayer._play_level_music()
	get_tree().paused = false


func _on_start_button_pressed() -> void:
	get_tree().change_scene_to_file("res://map/world.tscn")


func _on_title_animation_player_animation_finished(_anim_name: StringName) -> void:
	$TitleAnimationPlayer.play("menu_animation")
