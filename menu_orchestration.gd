extends VBoxContainer

func _ready() -> void:
	for button in get_children():
		if button is Button:
			button.pressed.connect(_orchestration.bind(button.name))
			
func _orchestration(button_name: String) -> void:
	match button_name:
		"PlayButton":
			get_tree().change_scene_to_file("res://main.tscn")
		"QuitButton":
			get_tree().quit()
