extends Control


func _on_startbutton_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level_screen.tscn")


func _on_musicbutton_pressed() -> void:
	Music.stream_paused = not Music.stream_paused


func _on_settings_pressed():
	$settings/settingstext.show()
