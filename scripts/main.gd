extends Node

var planet_scene = preload("res://scenes/planet.tscn")
var gravity_constant = 0.001

var curr_planet

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	#if curr_planet:
	#	curr_planet.change_size(curr_planet.size + 0.1)
	var planets = get_tree().get_nodes_in_group('planets')
	for planet in planets:
		planet.apply_gravity(planets.filter(func(planet_comp): return planet != planet_comp))
	
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == 1 and event.is_pressed():
		var planet = planet_scene.instantiate()
		curr_planet = planet
		#planet.size = 1
		planet.position = get_viewport().get_mouse_position()
		add_child(planet)
		planet.add_to_group('planets')
