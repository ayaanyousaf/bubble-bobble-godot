extends CharacterBody2D

const SPEED = 140.0

var direction = 1
var state = "ACTIVE"

func _ready() -> void:
	$HurtBox.body_entered.connect(_on_hurtbox_body_entered)

func _on_hurtbox_body_entered(body) -> void:
	if body.is_in_group("player") and state == "ACTIVE": 
		var level = get_tree().get_first_node_in_group("level")
		if level: 
			level.lose_life() 
	

func trap_enemy() -> void: 
	state = "TRAPPED"
	velocity = Vector2.ZERO
	set_physics_process(false)
	$CollisionShape2D.disabled = true

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	# Patrol at a constant velocity
	velocity.x = direction * SPEED

	move_and_slide()
	
	if is_on_wall():
		direction *= -1 # flip direction
		$Sprite2D.flip_h = direction > 0
