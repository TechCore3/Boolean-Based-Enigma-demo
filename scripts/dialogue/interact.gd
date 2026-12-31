extends Label

func _process(_delta: float):
	if Globals.can_interact == true:
		show()
	else:
		hide()  
