extends Control


func _on_fcfs_button_pressed() -> void:
	GameManager.selected_algorithm = "FCFS"
	get_tree().change_scene_to_file("res://scenes/menus/difficulty_selection.tscn")

func _on_sjf_button_pressed() -> void:
	GameManager.selected_algorithm = "SJF"
	get_tree().change_scene_to_file("res://scenes/menus/difficulty_selection.tscn")

func _on_round_robin_button_pressed() -> void:
	GameManager.selected_algorithm = "RR"
	get_tree().change_scene_to_file("res://scenes/menus/difficulty_selection.tscn")
