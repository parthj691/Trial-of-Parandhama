extends Control
@onready var score = $MarginContainer/VBoxContainer/score

func _ready():
	var mode 
	if Global.game_mode == 0:
		mode = "Super Easy"
	elif Global.game_mode == 1:
		mode = "Easy"
	elif Global.game_mode == 2:
		mode = "Normal"
	elif Global.game_mode == 3:
		mode = "Hard"
	
	Ui.visible = false
	score.text = "Your total kills are " + str(Global.points_stack) + ",
	Thanks for Playing and winning," + "
	Game Mode: " + mode + ", 
	The entry to Parandhama is yours."

func _on_exit_pressed():
	Global.points_stack = 0
	Global.points = 0
	Global.minute_number = 1
	Global.full_won = false
	get_tree().change_scene_to_file("res://scene/texty_things/menu.tscn")
