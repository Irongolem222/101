extends Control



func _on_playagain_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level_screen.tscn")
