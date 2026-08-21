extends Control
@onready var main_buttons: VBoxContainer = $"main buttons"
@onready var options: Panel = $Options
@onready var levels: Panel = $Levels





# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SaveData.reset_score()
	main_buttons.visible = true
	options.visible = false
	levels.visible=false



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_start_pressed() -> void:
	main_buttons.visible = false
	levels.visible=true



func _on_setting_pressed() -> void:
	main_buttons.visible = false
	options.visible = true



func _on_exit_pressed() -> void:
	get_tree().quit()


func _on_back_pressed() -> void:
	_ready()


func _on_level_1_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level1.tscn")

func _on_level_2_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level_2.tscn")


func _on_level_3_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/level_3.tscn")
