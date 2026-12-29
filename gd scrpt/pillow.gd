extends Area2D

@export var spot: Marker2D
var player = null
var carried = false
var placed = false

func _on_body_entered(body):
	if body.is_in_group("player"):
		player = body

func _on_body_exited(body):
	if body.is_in_group("player") and not carried:
		player = null

func _unhandled_input(event):
	if not event.is_action_pressed("interact") or placed or player == null:
		return
	if not carried:
		carried = true
		return
	print("trying to place")
	for area in get_overlapping_areas():
		print(area.name, " ", area.get_groups())
		if area.is_in_group("bed"):
			carried = false
			placed = true
			global_position = spot.global_position

func _process(_delta):
	if carried:
		global_position = player.global_position + Vector2(0, -20)
