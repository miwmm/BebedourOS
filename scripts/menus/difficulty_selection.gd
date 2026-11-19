
extends Control

@onready var basic_button: Button = $PanelContainer/CenterContainer/VBoxContainer/BasicButton
@onready var intermediate_button: Button = $PanelContainer/CenterContainer/VBoxContainer/IntermediateButton
@onready var advanced_button: Button = $PanelContainer/CenterContainer/VBoxContainer/AdvancedButton
@onready var back_button: Button = $PanelContainer/CenterContainer/VBoxContainer/BackButton


func _ready() -> void:
	basic_button.pressed.connect(_on_difficulty_selected.bind(0))
	intermediate_button.pressed.connect(_on_difficulty_selected.bind(1))
	advanced_button.pressed.connect(_on_difficulty_selected.bind(2))
	back_button.pressed.connect(_on_back_pressed)


func _on_difficulty_selected(index: int) -> void:
	GameManager.selected_scenario = index

	var scene_path: String = ""

	match GameManager.selected_algorithm:
		"FCFS":
			scene_path = "res://scenes/levels/fcfs_level.tscn"
		"SJF":
			scene_path = "res://scenes/levels/sjf_level.tscn"
		"RR":
			scene_path = "res://scenes/levels/rr_level.tscn"
		_:
			push_error("Algoritmo desconhecido.")
			return

	get_tree().change_scene_to_file(scene_path)


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file(
		"res://scenes/menus/algorithm_selection.tscn"
	)
