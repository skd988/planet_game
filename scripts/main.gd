extends Node

var planet_scene = preload("res://scenes/planet.tscn")

@onready var sun: RigidBody2D = $Sun

var planets_assets
var planet_index = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	planets_assets = Array(DirAccess.open('res://assets/planets/').get_files()).filter(func(path): return path.ends_with('.png')).map(func(path): return 'res://assets/planets/' + path)
	planets_assets.shuffle()
	#sun.set_texture("res://assets/planets/sprite_007.png")
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	#if curr_planet:
	#	curr_planet.change_size(curr_planet.size + 0.1)
	var planets = get_tree().get_nodes_in_group('planets')
	for planet in planets:
		planet.apply_gravity(planets.filter(func(planet_comp): return planet != planet_comp), delta)
	
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == 1 and event.is_pressed():
		var planet = planet_scene.instantiate()
		planet_index = (planet_index + 1) % planets_assets.size()
		#planet.size = 1
		planet.position = get_viewport().get_mouse_position()
		add_child(planet)
		planet.set_texture(planets_assets[planet_index])
		planet.add_to_group('planets')
