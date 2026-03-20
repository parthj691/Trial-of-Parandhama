extends Node

var game_timer = 60
var game_over = false
var clean = false

var node_creation_parent = null
var lost = false
var won = false
var full_won = false

var player = null
var player_moves = false
var stamina = 100
var points = 0
var points_stack = 0

#level noting
var level = 0
var minute_number = 1
var game_mode = 0


var camera = null 

func _process(delta):
	if lost and game_over:
		lost = false
		game_over = false
		get_tree().reload_current_scene() 
	if game_timer > 0:
		game_timer -= delta
	elif game_over == false and lost == false and game_timer <= 0:
		game_over = true
		won = true
		clean = true
		timer_finished()

func instance_node(node, location, parent):
	var instantiate = node.instantiate()
	parent.add_child(instantiate)
	instantiate.global_position = location 
	return instantiate 

func timer_finished():
	if minute_number == 1:
		Global.points_stack = Global.points
	elif minute_number < 5:
		Global.points_stack += Global.points
	elif minute_number == 5:
		Global.points_stack += Global.points
		Global.full_won = true
		await(get_tree().create_timer(5).timeout)
		Global.minute_number = 1
		get_tree().change_scene_to_file("res://scene/texty_things/credits_menu.tscn")
		
	await(get_tree().create_timer(5).timeout)
	points = 0
	level = 0
	player_moves = false
	game_timer = 60
	game_over = false
	stamina = 100
	clean = false
	if won == true and minute_number < 5:
		won = false
		minute_number += 1
		get_tree().reload_current_scene()
