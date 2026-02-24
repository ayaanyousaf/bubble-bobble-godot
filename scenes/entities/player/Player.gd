extends CharacterBody2D

# Load bubble scene
var bubble_scene = preload("res://scenes/entities/projectiles/Bubble.tscn")

var facing = 1 # last known direction

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

func _physics_process(delta: float) -> void:
	# Add horizontal input
	var direction := Input.get_axis("move_left", "move_right")
	
	if direction:
		velocity.x = direction * SPEED
		facing = direction
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	# Spawn bubbles when fire is pressed
	if Input.is_action_just_pressed("fire"):
		var b = bubble_scene.instantiate()
		get_parent().add_child(b)
		
		b.dir = facing # set direction of bubble's movement
		b.position = position + Vector2(facing * 20, 0) # set initial bubble spawn position
	
	move_and_slide()
