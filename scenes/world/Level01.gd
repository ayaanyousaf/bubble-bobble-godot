extends Node2D

var score = 0

# Called when the node enters the scene tree for the first time.
func add_score(points: int) -> void: 
	score += points
	
	print("Score: ", score)
