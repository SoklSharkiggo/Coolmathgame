extends Camera2D

var shake_strength: float = 0.0
var shake_decay: float = 8.0

func shake(strength: float = 10.0):
	shake_strength = strength

func _process(delta):
	if shake_strength > 0.1:
		shake_strength = lerpf(shake_strength, 0.0, shake_decay * delta)

		offset = Vector2(
			randf_range(-shake_strength, shake_strength),
			randf_range(-shake_strength, shake_strength)
		)
	else:
		offset = Vector2.ZERO
		shake_strength = 0.0
