extends Control

const FONT = preload("res://font/KiwiSoda.ttf")
const FONT_SIZE = 12  # change this to resize all numbers

func _ready():
	for i in range(1, 25):
		var button = find_child("level" + str(i))

		var label = button.get_node_or_null("Label")
		if label == null:
			label = Label.new()
			label.name = "Label"
			button.add_child(label)

		label.text = str(i)
		label.add_theme_font_override("font", FONT)
		label.add_theme_font_size_override("font_size", FONT_SIZE)
		label.add_theme_color_override("font_color", Color.BLACK)
		label.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER

		button.disabled = i != 1
		if i == 1:
			button.pressed.connect(_on_level1_pressed)

func _on_level1_pressed():
	get_tree().change_scene_to_file("res://scenes/level_1.tscn")
