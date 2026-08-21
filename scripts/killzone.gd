extends Area2D
@onready var timer: Timer = $Timer



func _on_body_entered(body):
	if body.is_in_group("player"): 
		get_tree().paused = true


	timer.start()


func _on_timer_timeout() -> void:
	SaveData.reset_score()
	get_tree().reload_current_scene()
