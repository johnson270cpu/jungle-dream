extends Node

signal score_changed(new_score:int)
var score:int=0


func reset_score():
	score=0
	score_changed.emit(score)


func add_score(points:int):
	score+=points
	score_changed.emit(score)
