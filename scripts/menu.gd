extends Control

func _ready():
	Ui.visible = false


func _on_start_pressed():
	Global.game_mode = 0
	get_tree().change_scene_to_file("res://scene/levels/game.tscn")

func _on_exit_pressed():
	get_tree().quit()

func _on_start_2_pressed():
	Global.game_mode = 1
	get_tree().change_scene_to_file("res://scene/levels/game.tscn")

func _on_start_3_pressed():
	Global.game_mode = 2
	get_tree().change_scene_to_file("res://scene/levels/game.tscn")

func _on_start_4_pressed():
	Global.game_mode = 3
	get_tree().change_scene_to_file("res://scene/levels/game.tscn")
