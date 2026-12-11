extends Node2D

func _ready() -> void:
	countdown.call_deferred()
	Autoload.collected.connect(cfclctd)
	
func countdown():
	$Timer.start(Autoload.timer)
	spawn_coffee()

func cfclctd():
	Autoload.nextround()
	countdown()

func _process(_delta):
	var remaining = ceil($Timer.time_left)
	$Node/Label.text = str(int(remaining))


@onready var coffee_scene = preload("res://Scenes/coffeemachene.tscn")
@onready var spawn_points =  $"../../CMSpawnpoints"

var coffee_machine: Area2D
var last_spawn: Node2D

func spawn_coffee():
	var points = spawn_points.get_children()
	points.erase(last_spawn)

	if points.is_empty():
		return

	var point = points.pick_random()

	if not is_instance_valid(coffee_machine):
		coffee_machine = coffee_scene.instantiate()
		get_tree().current_scene.add_child(coffee_machine)

	coffee_machine.global_position = point.global_position
	last_spawn = point

	print("Marker: ", point.global_position)
	print("Machine: ", coffee_machine.global_position)
