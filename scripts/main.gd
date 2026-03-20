extends Node2D

var enemy_1 = preload("res://scene/enemies/enemy.tscn")
var enemy_2 = preload("res://scene/enemies/enemy1.tscn")
var enemy_3 = preload("res://scene/enemies/enemy2.tscn")
var bomb_1 = preload("res://scene/enemies/bomb.tscn")
var total_minutes
var wall = preload("res://scene/effects/wall.tscn")

# Called when the node enters the scene tree for the first time.
func _ready():
	Global.clean = false
	Global.won = false
	Global.lost = false
	Global.points = 0
	total_minutes = float((30 + (Global.game_mode * 15))*5)/60
	Global.game_timer = 30 + (Global.game_mode * 15)
	print(Global.game_timer, Global.game_mode)
	Global.node_creation_parent = self
	if Global.minute_number == 1:
		Global.points = 0
		DialogueManager.start_dialogue([
			"You wake up.",
			"You are a Gunsmen.",
			"You have a UFO instead of legs.",
			"You are lost in void.", 
			"'Defeat the slimes to proceed.'",
			"That is the last thing you remember.",
			"The advance of slimes gives you no more time to think..."
		])
	elif Global.minute_number == 2:
		
		DialogueManager.start_dialogue([
			"You fight for survival.",
			"You see them stop when you thrust your engine.",
			"You realize, engine doesnt run infinitely.",
			"You realize the horde has just began and will continue until the minute passes.",
			"For "+ str(30 + (Global.game_mode * 15)) +" seconds your aim is to SURVIVE, while facing these diabolical eyes..."
		])
	elif Global.minute_number == 3:
		DialogueManager.start_dialogue([
			"You are tired.",
			"You remember your tale slightly.",
			"You realize the entire test of 5 minutes the ANCESTOR had promised had similar stages.",
			"You understand that now, surviving these "+ str(total_minutes) +" minutes will give you an entry in Parandhama.",
			"Parandhama a place of extreme pleasure, power and peace.",
			"Created by the strongest existence whose name has been forgotten ANCESTOR.",
			"You are tempted to succeed and enter, so shall you continue your TRIAL."
		])
	elif Global.minute_number == 4:
		DialogueManager.start_dialogue([
			"You hate the decision of entering the field of Parandhama.",
			"These random blasts of destruction are to blame, beautiful as they may be they sure kill.",
			"Field of Parandhama allows beings only those who have faced the TRIAL and survived.",
			"Survived by extreme luck, combat and intelligence against the field guards.",
			"You realize fighting means to ABANDON the harsh, cruel and perilous world of void and attain Immortality.",
			"While the realisation brings emotions and questions your choices your time to think is cut short..."
		])
	elif Global.minute_number == 5:
		DialogueManager.start_dialogue([
			"Another minute and you win, but.",
			"You see the golems slowing you with their stones, fear arises within you.",
			"You realize engine doesnt run infinitely.",
			"You realize the horde will chomp on you if you make a mistake.",
			"You clench your gun again knowing well its do or die.",
			"For "+ str(30 + (Global.game_mode * 15)) +" seconds your aim is to SURVIVE, the last stage of the TRIAL."
		])
		Global.instance_node(wall, Vector2(0, 0), self)
	if not DialogueManager.dialogue_finished.is_connected(_on_intro_finished):
		DialogueManager.dialogue_finished.connect(_on_intro_finished)
	# Listen for when the dialogue ends to start the fight
	Ui.visible = true
	Global.level = 0
	Global.won = false
	Global.lost = false
	Global.stamina = 100
	Global.clean = false

# THIS runs only when the text box is GONE
func _on_intro_finished():
	print("Dialogue over! Starting timers...")
	$enemy_spawn_timer.start()
	$difficulty_timer.start()

func _exit_tree():
	Global.node_creation_parent = null

func _process(delta):
	if Input.is_action_just_pressed("exit"):
		get_tree().change_scene_to_file("res://scene/menu.tscn")


func _on_enemy_spawn_timer_timeout():
	
	if Global.minute_number == 1:
		var enemy_position = _enemy_position()
		Global.instance_node(enemy_1,enemy_position,self)
		$enemy_spawn_timer.wait_time *= 0.99
	elif Global.minute_number == 2:
		var enemy_position = _enemy_position()
		var enemy_position2 = _enemy_position()
		Global.instance_node(enemy_1,enemy_position,self)
		Global.instance_node(enemy_2,enemy_position2,self)
	elif Global.minute_number == 3:
		var enemy_position2 = _enemy_position()
		var bomb_postion = _bomb_position()
		Global.instance_node(enemy_2,enemy_position2,self)
		Global.instance_node(bomb_1, bomb_postion, self)
	elif Global.minute_number == 4:
		var enemy_position = _enemy_position()
		Global.instance_node(enemy_3, enemy_position, self)
		var bomb_postion = _bomb_position()
		Global.instance_node(bomb_1, bomb_postion, self)
	elif Global.minute_number == 5:
		var enemy_position = _enemy_position()
		var enemy_position2 = _enemy_position()
		Global.instance_node(enemy_3, enemy_position, self)
		Global.instance_node(enemy_2,enemy_position2,self)
		var bomb_postion = _bomb_position()
		Global.instance_node(bomb_1, bomb_postion, self)

func _enemy_position():
	var enemy_position = Vector2(randf_range(-80,1480),randf_range(-45,800))
		
	while enemy_position.x < 1280 and enemy_position.x > -80 and enemy_position.y < 720 and enemy_position.y > -45:
		enemy_position = Vector2(randf_range(-160,670),randf_range(-90,390))
	return enemy_position

func _bomb_position():
	return Vector2(randf_range(0, 1280), randf_range(0, 720))

func _on_difficulty_timer_timeout():
	if $enemy_spawn_timer.wait_time > 0.5:
		$enemy_spawn_timer.wait_time -= 0.2
	Global.level += 1
