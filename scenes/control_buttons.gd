extends Control
@onready var pause: TouchScreenButton = $CanvasLayer/Pause
@onready var play: TouchScreenButton = $CanvasLayer/Play
@onready var options: Panel = $CanvasLayer/Options
@onready var score_label: Label = $CanvasLayer/ScoreLabel
@onready var game_timer: Timer = $GameTimer
@onready var timer_label: Label = $CanvasLayer/TimerLabel
@onready var back: TouchScreenButton = $CanvasLayer/Options/Back
@onready var congrats_label: Label = $CanvasLayer/CongratsLabel

var level_times = {
	"level1": 90,
	"level2": 90,
	"level3": 20
}

func _process(delta):
	var time_left = game_timer.time_left
	var minutes = int(time_left / 60)
	var seconds = int(time_left) % 60
	var milliseconds = int((time_left - int(time_left)) * 100)
	timer_label.text = str(minutes).pad_zeros(2) + ":" + str(seconds).pad_zeros(2)+ ":" + str(milliseconds).pad_zeros(2)





# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	congrats_label.visible=false
	var current_scene = get_tree().current_scene
	var level_name = current_scene.name
	# Start timer with correct time
	if level_name in level_times:
		game_timer.stop()
		game_timer.wait_time = level_times[level_name]
		game_timer.one_shot = true
		game_timer.start()

	update_score_text(SaveData.score)
	SaveData.score_changed.connect(_on_score_changed)
	play.visible=false
	pause.visible=true
	options.visible=false

func _on_score_changed(new_score:int):
	update_score_text(new_score)

func update_score_text(value:int):
	score_label.text="Coins: %d"% value
	congrats_label.text="\nYou have Got 😏 
  %d Coins "%value



# Called every frame. 'delta' is the elapsed time since the previous frame.


func _on_back_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")


func _on_pause_pressed() -> void:
	back.visible=false
	get_tree().paused=true
	play.visible=true
	pause.visible=false
	options.visible=true


func _on_play_pressed() -> void:
	get_tree().paused=false
	pause.visible=true
	play.visible=false
	options.visible=false


func _on_game_timer_timeout() -> void:
	game_timer.stop()
	congrats_label.visible=true


func _on_finish_button_pressed() -> void:
	congrats_label.visible=true
	game_timer.stop()


func _on_ok_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
