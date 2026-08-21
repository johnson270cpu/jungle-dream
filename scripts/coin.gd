extends Area2D
@export var points:int=1

@onready var sfx: AudioStreamPlayer2D = $sfx
@onready var animation_player: AnimationPlayer = $AnimationPlayer


func _ready():
	body_entered.connect(_on_body_entered)



func _on_body_entered(body):
	SaveData.add_score(points)
	animation_player.play("pickup")
	return
	
