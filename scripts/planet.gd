extends RigidBody2D

@export var size := 1
var gravity_constant = 50000
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var sprite_2d: Sprite2D = $Sprite2D
@export var angle := 0
@export var force := 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#angle = randf_range(0, 360)
	mass = size
	collision_shape_2d.scale.x = size
	collision_shape_2d.scale.y = size
	sprite_2d.scale.x = size
	sprite_2d.scale.y = size
	
func apply_gravity(planets):
	apply_force(Vector2.from_angle(angle) * force)
	for planet in planets:
		var dir = position.direction_to(planet.position)
		var dist = position.distance_squared_to(planet.position)
		apply_force(dir * (mass * planet.mass * gravity_constant) / dist)
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
