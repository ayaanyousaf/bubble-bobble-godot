extends Node2D

signal game_over

var score = 0 # player score
var lives = 3 # player lives
var i_frames = 0.0 # invincibility frames after being hit

@onready var hud = $HUD

func _ready() -> void: 
	hud.update_score(score)
	hud.update_lives(lives)

func add_score(points: int) -> void: 
	score += points
	hud.update_score(score)
	
func lose_life(): 
	if i_frames > 0: 
		return 
		
	lives -= 1 
	i_frames = 1.0
	
	hud.update_lives(lives)
	
	if lives <= 0: 
		lives = 0
		hud.update_lives(lives)
		game_over.emit()

func _physics_process(delta: float) -> void:
	if i_frames > 0: 
		i_frames -= delta
