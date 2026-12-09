extends RigidBody2D

@export var size := 1.0
var gravity_constant = 50000
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var sprite_2d: Sprite2D = $Sprite2D
@export var angle := 0
@export var force := 0
var get_larger = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#angle = randf_range(0, 360)
	change_size(size)

func change_size(new_size: float) -> void:
	size = new_size
	mass = new_size
	collision_shape_2d.scale.x = new_size
	collision_shape_2d.scale.y = new_size
	sprite_2d.scale.x = new_size
	sprite_2d.scale.y = new_size

func apply_gravity(planets) -> void:
	apply_torque(100*size**2)
	apply_force(Vector2.from_angle(angle) * force)
	for planet in planets:
		var dir = position.direction_to(planet.position)
		var dist = position.distance_squared_to(planet.position)
		apply_force(dir * (mass * planet.mass * gravity_constant) / dist)

func _input(event):
	if event is InputEventMouseButton and not event.is_pressed():
		get_larger = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if get_larger:
		change_size(size + 0.1)
