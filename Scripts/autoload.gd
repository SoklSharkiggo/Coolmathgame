extends Node


var roundd = 1

var timer = 60

func nextround():
	roundd += 1
	timer = floor((timer*0.9)+1)
	
signal collected
