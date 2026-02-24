extends Node2D

@export var menu_scene: PackedScene
@export var level_scene: PackedScene
@export var gameover_scene: PackedScene

var screen

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	display_menu()
	
func _input(event): 
	if event.is_action_pressed("fire"):
		if screen != null and screen.is_in_group("menu"): 
			start_game()
		elif screen != null and screen.is_in_group("gameover"): 
			start_game()

func clear_screen(): 
	if screen: 
		screen.queue_free()
		screen = null

func display_menu(): 
	clear_screen()
	screen = menu_scene.instantiate()
	add_child(screen)
	
func start_game(): 
	clear_screen()
	screen = level_scene.instantiate()
	add_child(screen)
	
	# Check if the game is over
	screen.game_over.connect(display_game_over)

func display_game_over(): 
	clear_screen()
	screen = gameover_scene.instantiate()
	add_child(screen)
	
func _process(delta: float):
	if Input.is_action_just_pressed("restart"):
		start_game()
