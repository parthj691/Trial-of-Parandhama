extends CharacterBody2D
@onready var reload_speed = $reload_speed

const speed = 500.0
const accel = 6

var can_shoot = true
var is_dead = false
var death_handled = false
var stamina = Global.stamina
var max_stamina = Global.stamina
var min_stamina = 0

var input: Vector2
var bullet = preload("res://scene/bullet.tscn")

func _ready():
	Global.player = self
	if Global.minute_number > 3:
		reload_speed.wait_time = 0.08

func _exit_tree():
	Global.player = null 

func get_input():
	input.x = Input.get_action_strength("right") - Input.get_action_strength("left")
	input.y = Input.get_action_strength("down") - Input.get_action_strength("up")
	return input.normalized()

func _process(delta):
	var playerInput = get_input()
	var mouse_position = get_global_mouse_position()
	look_at(mouse_position)
	if is_dead == false :
		if stamina > 0:
			velocity = lerp(velocity,playerInput * speed,delta * accel)
			move_and_slide()
		
		Global.player_moves = velocity.length() > 1.0
		# --- STAMINA DRAIN FOR MOVING ---
		if Input.is_action_pressed("right") or Input.is_action_pressed("left") or Input.is_action_pressed("up") or Input.is_action_pressed("down"):
			# Drains stamina per second while moving
			stamina -= 10 * delta 
		else:
			# Optional: Regenerate stamina when standing still
			stamina += 3.5 * delta
			
		# Keep stamina within bounds (0 to 10)
		stamina = clamp(stamina, min_stamina, max_stamina)

		# --- STAMINA CHECK FOR SHOOTING ---
		# Added "stamina > 0" to the condition
		if Input.is_action_pressed("click") and Global.node_creation_parent != null and can_shoot and stamina > 0.1:
			Global.instance_node(bullet, global_position,Global.node_creation_parent)
			can_shoot = false
			$reload_speed.start()
	elif is_dead and not death_handled:
		death_handled = true
		_handle_death()
	global_position.x = clamp(global_position.x,24,1256)
	global_position.y = clamp(global_position.y,24,696)


func _on_reload_speed_timeout():
	can_shoot = true

func _handle_death():
	await (get_tree().create_timer(2).timeout)
	Global.game_over = true

func _on_area_2d_area_entered(area):
	if area.is_in_group("playerdamager"):
		if stamina > 0:
			stamina -= 10
		area.get_parent().queue_free()
