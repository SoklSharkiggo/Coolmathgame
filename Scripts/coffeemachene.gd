extends Area2D




func _on_body_entered(body):
	print("Entered: ", body.get_groups())
	if body.is_in_group("player"):
		print("player")
		Autoload.dead = true
		get_tree().current_scene.get_node("CanvasLayer/Main Clock/Timer").paused = true
		get_tree().current_scene.get_node("player/AnimatedSprite2D").play("drink")
		await get_tree().current_scene.get_node("player/AnimatedSprite2D").animation_finished
		get_tree().current_scene.get_node("CanvasLayer/Main Clock/Timer").paused = false
		Autoload.dead = false
		Autoload.collected.emit()
