extends Control
@onready var score = $score
@onready var timer = $timer
@onready var lost = $lost
@onready var won = $won
@onready var won_2 = $won2

func _process(delta):
	score.text =  "lvl: "+ str(Global.level) +  (" kills: ")  + str(Global.points)
	
	timer.text =  ""  + str(int(Global.game_timer))
	
	if Global.lost == true and Global.won == false:
		lost.visible = true
	else:
		lost.visible = false
	
	if Global.won == true and Global.minute_number != 5:
		won.text =  "You have survived!!!
		Victor of the " + str(Global.minute_number) + "th Trial
		Total Kills: " + str(Global.points_stack)
		won.visible = true
	elif Global.won == false:
		won.visible = false
	
	if Global.full_won and Global.minute_number == 5:
		won_2.text =  "You have survived!!!
		Victor of the " + str(Global.minute_number) + " Trial
		Total Kills: " + str(Global.points_stack) + "
		Your entry to Parandhama
		is confirmed!!!"
		won_2.visible = true
	elif Global.full_won and Global.minute_number < 5:
		won_2.visible = false
