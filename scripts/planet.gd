extends RigidBody2D

var gravity_constant = 100
@export var size := 1.0
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var sprite_2d: Sprite2D = $Sprite2D
@export var drift_direction := Vector2.ZERO
@export var force := 0.0
@export var in_creation = true

func _ready() -> void:
	change_size(size)

func set_texture(planet_asset):	
	sprite_2d.texture = ImageTexture.create_from_image(Image.load_from_file(planet_asset))
	
func change_size(new_size: float) -> void:
	size = new_size
	mass = new_size
	collision_shape_2d.scale.x = new_size
	collision_shape_2d.scale.y = new_size
	sprite_2d.scale.x = new_size
	sprite_2d.scale.y = new_size

func apply_gravity(planets) -> void:
	for planet in planets:
		var dir = position.direction_to(planet.position)
		var dist = position.distance_squared_to(planet.position)
		apply_force(dir * (mass * planet.mass * gravity_constant) / dist)

func _input(event):
	if event is InputEventMouseButton and not event.is_pressed() and in_creation:
		in_creation = false

		drift_direction = (position - get_viewport().get_mouse_position())
		force = drift_direction.length()
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if in_creation:
		change_size(size + 0.1)
	apply_force(drift_direction * force)
	drift_direction = linear_velocity.normalized()
	apply_torque(100*size**2)
