extends Area2D

func _process(_delta):
	visible = $"../DoneBox".visible

func _on_body_entered(body):
	if body.is_in_group("player") and visible:
		get_tree().change_scene_to_file.call_deferred("res://scenes/endscene.tscn")
