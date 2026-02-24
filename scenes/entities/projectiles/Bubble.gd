extends Area2D

const SPEED_X = 300.0 # horizontal speed of bubble
const FLOAT_SPEED = 100.0 # speed at which the bubble floats up
const LIFETIME = 2.5  # how long the bubble lasts (seconds)

var dir = 1
var float_up = false
var timer = 0.0

func _process(delta: float) -> void:
	timer += delta
	
	# Bubble floats up after 0.7s
	if timer > 0.4: 
		float_up = true 
		
	if float_up: 
		position.y -= FLOAT_SPEED * delta
	else: 
		position.x += dir * SPEED_X * delta
	
	# Pop the bubble when it reaches lifetime
	if timer > LIFETIME: 
		queue_free()
