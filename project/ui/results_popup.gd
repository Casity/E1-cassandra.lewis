extends Control

@export var cannon : Node


func _process(_delta: float) -> void:
	%results.text = cannon.result


func _on_menu_button_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://start_screen/title_screen.tscn")
