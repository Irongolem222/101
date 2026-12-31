extends Control



func _ready():
	for i in range(1, 25):
		var button = find_child("level" + str(i))
		if i == 1:
			button.pressed.connect(_on_level1_pressed)
		else:
			button.pressed.connect($"under construction!!".show)


func _on_level1_pressed():
	get_tree().change_scene_to_file("res://scenes/level_1.tscn")


func _on_musicbutton_pressed() -> void:
	Music.stream_paused = not Music.stream_paused
