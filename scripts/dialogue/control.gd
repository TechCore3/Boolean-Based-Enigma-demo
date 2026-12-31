extends Control



func _process(_delta: float):
	if Globals.text_box_control_visible == true:
		show()
	else:
		hide()
