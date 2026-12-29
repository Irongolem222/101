extends Area2D

@export var stages: Array[Texture2D]
var taps = 0

func _input(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		var mouse = $Sprite2D.get_local_mouse_position()
		print("click ", mouse)
		if $Sprite2D.get_rect().has_point(mouse) and taps < 10:
			taps += 1
			print(taps)
			if taps == 3:
				$Sprite2D.texture = stages[1]
			if taps == 6:
				$Sprite2D.texture = stages[2]
			if taps == 10:
				$Sprite2D.texture = stages[3]
