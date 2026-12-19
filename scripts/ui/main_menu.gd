class_name MainMenu
extends Control
## Entry menu for ADWA: The Untold Story.
## Opens the basic 3D test scene when the Start Game button is pressed.

const TEST_SCENE_PATH := "res://scenes/world/test_scene.tscn"

@onready var start_game_button: Button = %StartGameButton


func _ready() -> void:
	start_game_button.pressed.connect(_on_start_game_pressed)
	start_game_button.grab_focus()


func _on_start_game_pressed() -> void:
	var err := get_tree().change_scene_to_file(TEST_SCENE_PATH)
	if err != OK:
		push_error("Failed to load test scene '%s' (error %d)." % [TEST_SCENE_PATH, err])

