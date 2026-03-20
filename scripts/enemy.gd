extends Sprite2D

var speed = 75
@onready var anim = $AnimatedSprite2D

var velocity = Vector2()

var stun = false

var hp = 1 + Global.level + Global.minute_number

var blood_particles = preload("res://scene/blood_particles.tscn")

func _ready():
	rng.randomize()
	# Call the function to set a random color when the enemy spawns.
	set_random_color()
# Create an array with the colors you want.
var colors = [
	# --- Vibrants ---
	Color.CORAL, Color.GOLD, Color.CHARTREUSE, Color.DARK_TURQUOISE, 
	Color.DEEP_PINK, Color.ORANGE_RED, Color.SPRING_GREEN,
	
	# --- Pastels & Soft Tones ---
	Color.LIGHT_SKY_BLUE, Color.PALE_VIOLET_RED, Color.MINT_CREAM, Color.THISTLE, 
	Color.PEACH_PUFF, Color.LIGHT_SALMON, Color.AQUAMARINE, Color.LAVENDER,
	
	# --- Deep & Rich ---
	Color.CRIMSON, Color.REBECCA_PURPLE, Color.MIDNIGHT_BLUE, Color.SEA_GREEN, 
	Color.DARK_SLATE_BLUE, Color.INDIAN_RED, Color.SADDLE_BROWN, Color.TEAL
]

# A random number generator is good practice for more robust randomness.
var rng = RandomNumberGenerator.new()

func _process(delta):
	if Global.player != null && stun == false:
		if Global.player_moves == false:
			velocity = global_position.direction_to(Global.player.global_position)
		else:
			velocity = Vector2.ZERO
	elif stun:
		velocity = lerp(velocity,Vector2(0,0), 0.3)
	
	if (Global.player.position.x - position.x) < 0 :
		anim.flip_h = true
	else :
		anim.flip_h = false
	
	global_position += velocity* speed * delta 
	
	if hp <= 0 or Global.clean == true:
		if Global.camera != null and Global.clean == false:
			Global.camera.screen_shake(60,0.2)
		if Global.clean == false:
			Global.points += 1
		if Global.node_creation_parent != null:
			var blood_particles_instance = Global.instance_node(blood_particles,global_position,Global.node_creation_parent)
			blood_particles_instance.rotation = velocity.angle()
		
		queue_free()


func _on_hitbox_area_entered(area):
	if area.is_in_group("enemydamager") and stun == false:
		modulate = Color.WHITE
		velocity = -velocity*6
		hp -= 1
		stun = true
		$stun.start()
		area.get_parent().queue_free()

func set_random_color():
	# Get a random index from 0 to the number of colors in the array minus one.
	var random_index = rng.randi_range(0, colors.size() - 1)
	
	# Get the color from the array using the random index.
	var selected_color = colors[random_index]
	
	# Apply the color to the animated sprite.
	# The 'self_modulate' property changes the entire sprite's color.
	anim.self_modulate = selected_color


func _on_stun_timeout():
	stun = false


func _on_hitbox_body_entered(body):
	if body.name == ("player") and Global.won == false:
		Global.lost = true
		body.is_dead = true
		await(get_tree().create_timer(2).timeout)
		
		Global.game_over = true
