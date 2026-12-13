extends CharacterBody2D

@export var speed: float = 600.0
@onready var anim = $AnimatedSprite2D

func _physics_process(_delta: float) -> void:
	if Autoload.dead == true:
		return
	var input_direction := Input.get_vector("left", "right", "up", "down")
	
	velocity = input_direction * speed
	move_and_slide()
	update_animation()

func update_animation():
	if velocity.length() > 0:
		anim.play("walk")
	else:
		anim.play("idle")

	if velocity.x != 0:
		anim.flip_h = velocity.x < 0
