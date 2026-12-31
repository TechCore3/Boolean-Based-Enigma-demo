extends RichTextLabel

func _process(_delta: float):
	if Globals.press_to_continue_visible == true:
		show()
	else:
		hide()  
