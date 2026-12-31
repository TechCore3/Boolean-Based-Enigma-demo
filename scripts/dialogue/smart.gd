extends Area2D

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	
func _on_body_entered(body: Node2D):
	if body.is_in_group("player"):
		Globals.can_interact = true
		Globals.interact_text_show = true
		Globals.file_needed = "res://assets/dialogue/smartone.txt"
		

func _on_body_exited(body: Node2D):
	if body.is_in_group("player"):
		Globals.can_interact = false
		Globals.interact_text_show = false
		Globals.file_needed = ""
