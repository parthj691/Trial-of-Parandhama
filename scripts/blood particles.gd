extends CPUParticles2D
@onready var timer_2 = $Timer2



func _on_timer_timeout():
	set_process(false)
	set_physics_process(false)
	set_process_input(false)
	set_process_internal(false)
	set_process_unhandled_input(false)
	set_process_unhandled_key_input(false)
	timer_2.start()


func _on_timer_2_timeout():
	queue_free()
