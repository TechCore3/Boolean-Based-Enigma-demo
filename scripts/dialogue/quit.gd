extends RichTextLabel


func _process(_delta: float):
	if Globals.quit_visible == true:
		show()
	else:
		hide()  
