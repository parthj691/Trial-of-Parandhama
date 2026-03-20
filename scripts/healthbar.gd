extends ProgressBar

var parent 
var max_value_amount
var min_value_amount

func _ready():
	parent = get_parent()


func _process(delta):
	max_value_amount = parent.max_stamina
	min_value_amount = parent.min_stamina
	self.value = parent.stamina
	self.max_value = max_value_amount
	self.min_value = min_value_amount
	if parent.stamina != max_value_amount:
		self.visible = true 
		if parent.stamina == min_value_amount:
			self.visible = false
	else:
		self.visible = false 
