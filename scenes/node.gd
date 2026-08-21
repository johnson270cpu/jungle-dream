extends Node
@onready var score_label: Node = %ScoreLabel


var score=0

# Called when the node enters the scene tree for the first time.
func add_point():
	score+=1
	score_label.text = "Coins:" + str(score)



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
