extends Node2D

func _ready() -> void:
	Autoload.dead = true
	$"../Sprite2D3/Label".text = "    Collect \n 11 coffees"
	$"../Sprite2D3".visible = true
	await get_tree().create_timer(2.0).timeout
	$"../Sprite2D3".visible = false
	Autoload.dead = false
	Autoload.roundd = 0
	countdown.call_deferred()
	Autoload.collected.connect(cfclctd)
	Autoload.race11.connect(On_race)
	Autoload.race11.connect(On_race)
	
func countdown():
	$Timer.start(Autoload.timer)
	spawn_coffee()

func cfclctd():
	print("Time: ", $Timer.time_left)
	print("Stopped: ", $Timer.is_stopped())
	print("Paused: ", $Timer.paused)
	Autoload.nextround()
	print("Round: ", Autoload.roundd)

	if Autoload.roundd >= 11:
		on_11()
		return
		
	if Autoload.roundd < 10:
		$"../Sprite2D3/Label".text = str(Autoload.roundd) + " collected"
		$"../Sprite2D3".visible = true
		await get_tree().create_timer(2.0).timeout
		$"../Sprite2D3".visible = false
		spawn_coffee()

func _process(_delta):
	var remaining = ceil($Timer.time_left)
	$Node/Label.text = "%02d : %02d" % [int(remaining) / 60, int(remaining) % 60]
	$"../../player/PointLight2D".energy = 1.5
	$"../../CanvasModulate".color = Color("222222")
	if remaining <= 30 and not $Timer.is_stopped():
		$"../../AudioStreamPlayer".stop()
		if not $"../../AudioStreamPlayer2".playing:
			$"../../AudioStreamPlayer2".play()
		$"../../CanvasModulate".color = Color("121212ff")
		$Node/Label.add_theme_color_override("font_color", Color("ffc400ff"))
		if remaining <= 15:
			$"../../player/PointLight2D".energy = 1
			$Node/Label.add_theme_color_override("font_color", Color("800000ff"))
	else:
		$Node/Label.add_theme_color_override("font_color", Color("ffffffff"))
	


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

	#print("Marker: ", point.global_position)
	#print("Machine: ", coffee_machine.global_position)


func _on_timer_timeout() -> void:
	print("TIMER EXPIRED")
	$"../../AudioStreamPlayer2".stop()
	Autoload.dead = true
	$Timer.stop()
	get_viewport().get_camera_2d().shake(10.0)
	$"../../player/AnimatedSprite2D".play("fired")
	await $"../../player/AnimatedSprite2D".animation_finished
	get_viewport().get_camera_2d().shake(10.0)
	$"../Sprite2D".visible = true
	await get_tree().create_timer(5.0).timeout
	get_tree().change_scene_to_file("res://Scenes/start.tscn")
	
func On_race():
	$Timer.stop()
	$"../Sprite2D3/Label".text = "Get coffee\nfrom Boss"
	$"../Sprite2D3".visible = true
	await get_tree().create_timer(2.0).timeout
	$"../Sprite2D3".visible = false
	coffee_machine.global_position = $"../../lastcoffee".global_position
	$Timer.wait_time = 30
	$"../../AudioStreamPlayer".stop()
	$"../../AudioStreamPlayer2".play()
	$Timer.start()
	
func on_11():
	$Timer.stop()
	$"../../AudioStreamPlayer2".stop()
	$"../Sprite2D3/Label".text = "You are\nPROMOTED"
	$"../Sprite2D3".visible = true
	await get_tree().create_timer(5.0).timeout
	$"../Sprite2D3".visible = false
	get_tree().change_scene_to_file("res://Scenes/start.tscn")
