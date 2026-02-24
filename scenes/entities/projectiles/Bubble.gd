extends Area2D

const SPEED_X = 300.0 # horizontal speed of bubble
const FLOAT_SPEED = 70.0 # speed at which the bubble floats up
const LIFETIME = 3.0  # how long the bubble lasts (seconds)

var dir = 1
var float_up = false
var timer = 0.0

var trapped_enemy: Node = null

func _ready() -> void:
	body_entered.connect(_on_body_trapped)

func _on_body_trapped(body: Node) -> void: 
	# If an enemy is already trapped and player touches the bubble, pop it.
	if trapped_enemy != null and body.is_in_group("player"):
		pop()
		return
	
	# Trap the enemy otherwise
	if trapped_enemy == null and body.is_in_group("enemies"):
		trapped_enemy = body
		body.trap_enemy()

func _process(delta: float) -> void:
	timer += delta
	
	# Bubble floats up after 0.7s
	if timer > 0.4: 
		float_up = true 
		
	if float_up: 
		position.y -= FLOAT_SPEED * delta
	else: 
		position.x += dir * SPEED_X * delta
	
	# Move trapped enemy with the bubble
	if trapped_enemy != null: 
		trapped_enemy.global_position = global_position
	
	# Pop the bubble when it reaches lifetime
	if timer > LIFETIME: 
		if trapped_enemy != null: 
			trapped_enemy.queue_free()
			trapped_enemy = null
		queue_free()

func pop() -> void: 
	if trapped_enemy != null: 
		trapped_enemy.queue_free()
		trapped_enemy = null
		
		# update score in level
		var level = get_tree().get_first_node_in_group("level")
		
		if level != null and level.has_method("add_score"): 
			level.add_score(100)
			
		queue_free()
