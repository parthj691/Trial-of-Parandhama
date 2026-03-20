extends Node2D

# The safe zone tile (100x100) - random position inside window
var safe_zone := Rect2()
var wall_color := Color(1, 1, 1, 0.95)
var progress := 0.0  # 0.0 = walls not started, 1.0 = fully closed
var duration = 30 + (Global.game_mode * 15)  # seconds to fully close
var elapsed := 0.0
var window_rect := Rect2(0, 0, 1280, 720)

func _ready():
	# Pick random position for the safe 100x100 tile
	var safe_x = randf_range(0, 1280 - 100)
	var safe_y = randf_range(0, 720 - 100)
	safe_zone = Rect2(safe_x, safe_y, 100, 100)

func _process(delta):
	elapsed += delta
	progress = clamp(elapsed / duration, 0.0, 1.0)
	queue_redraw()
	
	# Kill player if wall has reached them and they're outside safe zone
	if Global.player != null and progress > 0.01:
		var player_pos = Global.player.global_position
		if not safe_zone.has_point(player_pos):
			# check if wall has actually reached their position
			if _is_in_wall(player_pos):
				Global.player.is_dead = true
				Global.lost = true
				await(get_tree().create_timer(2).timeout)
				get_tree().reload_current_scene()


func _draw():
	# Top wall — creeps down toward safe zone top
	var top_wall_bottom = lerp(0.0, safe_zone.position.y, progress)
	draw_rect(Rect2(0, 0, 1280, top_wall_bottom), wall_color)

	# Bottom wall — creeps up toward safe zone bottom
	var bottom_wall_top = lerp(720.0, safe_zone.position.y + safe_zone.size.y, progress)
	draw_rect(Rect2(0, bottom_wall_top, 1280, 720 - bottom_wall_top), wall_color)

	# Left wall — creeps right toward safe zone left
	var left_wall_right = lerp(0.0, safe_zone.position.x, progress)
	draw_rect(Rect2(0, top_wall_bottom, left_wall_right, bottom_wall_top - top_wall_bottom), wall_color)

	# Right wall — creeps left toward safe zone right
	var right_wall_left = lerp(1280.0, safe_zone.position.x + safe_zone.size.x, progress)
	draw_rect(Rect2(right_wall_left, top_wall_bottom, 1280 - right_wall_left, bottom_wall_top - top_wall_bottom), wall_color)


func _is_in_wall(pos: Vector2) -> bool:
	var top = lerp(0.0, safe_zone.position.y, progress)
	var bottom = lerp(720.0, safe_zone.position.y + safe_zone.size.y, progress)
	var left = lerp(0.0, safe_zone.position.x, progress)
	var right = lerp(1280.0, safe_zone.position.x + safe_zone.size.x, progress)
	return pos.y < top or pos.y > bottom or pos.x < left or pos.x > right


func _on_area_2d_area_entered(area):
	if area.get_parent().name != "player":
		print("someone died" + area.get_parent().name)
		await (get_tree().create_timer(10).timeout)
