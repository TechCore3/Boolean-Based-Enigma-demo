extends Area2D

var value #bool
func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	
	
func _on_body_entered(body: Node2D):
	if body.is_in_group("cube"):
		value = true
		Globals.is_touching_button = true
		$TextureRect.texture = Globals.BUTTON_ON
func _on_body_exited(body: Node2D):
	if body.is_in_group("cube"):
		value = false
		Globals.is_touching_button = false
		$TextureRect.texture = Globals.BUTTON_OFF
			

func _check_value():
	return value #we cant know if it is null or bool until we open this box.
