extends Timer
var can_shoot = true
var bullet = preload("res://scene/bulletx.tscn")
@onready var enemy = $".."

func _process(delta):
	if Global.player_moves and can_shoot:
		Global.instance_node(bullet, enemy.position,Global.node_creation_parent)
		can_shoot = false
		self.start()


func _on_timeout():
	can_shoot = true
