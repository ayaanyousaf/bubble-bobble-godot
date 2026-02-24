extends Area2D

const SPEED_X = 300.0 # horizontal speed of bubble
const FLOAT_SPEED = 100.0 # speed at which the bubble floats up
const LIFETIME = 2.5  # how long the bubble lasts (seconds)

var dir = 1
var float_up = false
var timer = 0.0

var trapped_enemy: Node = null

func _ready() -> void:
	body_entered.connect(_on_body_trapped)

func _on_body_trapped(body: Node) -> void: 
	if trapped_enemy != null:
		return 
	if body.is_in_group("enemies"): 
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
