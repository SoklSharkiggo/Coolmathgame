extends Node


var roundd = 0

var timer = 431

var dead = false

func nextround():
	if roundd == 9:
		roundd += 1
		timer = 30
		Autoload.race11.emit()
	elif roundd == 11:
		timer = 0
		Autoload.win.emit()
	else:
		roundd += 1
	
signal collected
signal race11
signal win
