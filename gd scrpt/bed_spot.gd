extends Area2D

var player_near = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D):
	if body.is_in_group("player"):
		player_near = true
	

func _on_body_exited(body: Node2D):
	if body.is_in_group("player"):
		player_near = false

func _unhandled_input(event):
	if player_near and event.is_action_pressed("interact"):
		print("bed task started!")
