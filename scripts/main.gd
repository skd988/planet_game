extends Node


var gravity_constant = 0.001

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	var planets = get_tree().get_nodes_in_group('planets')
	for planet in planets:
		planet.apply_gravity(planets.filter(func(planet_comp): return planet != planet_comp))
