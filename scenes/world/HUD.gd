extends CanvasLayer

@onready var score_label: Label = $ScoreLabel
@onready var lives_label: Label = $LivesLabel if has_node("LivesLabel") else null

func update_score(score: int) -> void: 
	score_label.text = "Score: %d" % score
	
func update_lives(lives: int) -> void: 
	if lives_label != null: 
		lives_label.text = "Lives: %d" % lives
