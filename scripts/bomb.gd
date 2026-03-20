extends AnimatedSprite2D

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
func set_random_color():
	# Get a random index from 0 to the number of colors in the array minus one.
	var random_index = rng.randi_range(0, colors.size() - 1)
	
	# Get the color from the array using the random index.
	var selected_color = colors[random_index]
	
	# Apply the color to the animated sprite.
	# The 'self_modulate' property changes the entire sprite's color.
	self.self_modulate = selected_color
	

func _process(delta):
	if Global.clean == true:
		queue_free()
func _on_area_2d_body_entered(body):
	if body.name == ("player") and Global.won == false:
		body.is_dead = true
		Global.lost = true
		await(get_tree().create_timer(2).timeout)
		Global.game_over = true
	elif body.name == ("enemy") or body.name == ("enemy1"):
		body.queue_free()




func _on_timer_timeout():
	queue_free()


func _on_area_2d_area_entered(area):
	if area.is_in_group("enemydamager") or area.is_in_group("playerdamager"):
		area.queue_free()
