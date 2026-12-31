extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready():
	hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta) :
	if $"../Pillow".placed and $"../Pillow2".placed and $"../Blanket".taps >= 10:
		show()
