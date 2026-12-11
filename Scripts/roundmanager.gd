extends Node2D

func _ready() -> void:
	countdown()
	
func countdown():
	$Timer.start(Autoload.timer)

func _on_timer_timeout() -> void:
	Autoload.nextround()
	countdown()

func _process(_delta):
	var remaining = ceil($Timer.time_left)
	$Node/Label.text = str(int(remaining))
