extends CanvasLayer

signal dialogue_finished

@onready var text_label = $TextBackground/DialogueLabel
var dialogue_lines: Array = []
var current_line_index: int = 0
var is_typing: bool = false
var skip_typing: bool = false

func _ready():
	visible = false

func start_dialogue(lines: Array):
	dialogue_lines = lines
	current_line_index = 0
	visible = true
	Ui.visible = false
	get_tree().paused = true
	show_line()

func finish_dialogue():
	visible = false
	get_tree().paused = false
	Ui.visible = true
	emit_signal("dialogue_finished")

func show_line():
	if current_line_index >= dialogue_lines.size():
		finish_dialogue()
		return
	
	var full_text = dialogue_lines[current_line_index]
	
	# Place full text, let godot wrap it, then hide all of it
	text_label.text = full_text
	text_label.visible_characters = 0
	is_typing = true
	skip_typing = false
	
	# Wait one frame for layout to settle
	await get_tree().process_frame
	
	# Loop letter by letter
	for i in range(full_text.length()):
		if skip_typing:
			break
		text_label.visible_characters = i + 1
		await get_tree().create_timer(0.05).timeout
	
	# Make sure all text is visible at end
	text_label.visible_characters = full_text.length()
	is_typing = false

func _input(event):
	if event.is_action_pressed("ui_accept") and visible:
		if is_typing:
			# Skip to end instantly
			skip_typing = true
			text_label.visible_characters = text_label.text.length()
			is_typing = false
		else:
			current_line_index += 1
			show_line()
