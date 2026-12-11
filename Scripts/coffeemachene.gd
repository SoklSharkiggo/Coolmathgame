extends Area2D




func _on_body_entered(body):
	print("Entered: ", body.get_groups())
	if body.is_in_group("player"):
		print("player")
		Autoload.collected.emit()
