extends CanvasLayer


@onready var start_button:= $MarginContainer/VBoxContainer/ButtonArea/StartButton
@onready var options_button:= $MarginContainer/VBoxContainer/ButtonArea/OptionsButton
@onready var quit_button:= $MarginContainer/VBoxContainer/ButtonArea/QuitButton

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_button.pressed.connect(_on_start_pressed)
	options_button.pressed.connect(_on_options_pressed)
	quit_button.pressed.connect(_on_quit_pressed)


func _on_start_pressed() -> void:
	var scene_manager = get_tree().root.get_node("Main/SceneManager") as GameSceneManager
	if scene_manager:
		scene_manager.load_environment(GameSceneManager.GameLevel.TUTORIAL)


func _on_options_pressed() -> void:
	pass


func _on_quit_pressed() -> void:
	get_tree().quit()
