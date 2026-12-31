extends Area2D

var value #bool

func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	
func _on_body_entered(body: Node2D):
	if body.is_in_group("player"):
		Globals.can_interact = true
		
func _on_body_exited(body: Node2D):
	if body.is_in_group("player"):
		Globals.can_interact = false

func _process(_a):
	if Globals.can_interact and Input.is_action_just_pressed("interact"):
		if value == null or value == false:
			value = true
			$TextureRect.texture = Globals.LEVER_ON
			return
		if value == true:
			value = false
			$TextureRect.texture = Globals.LEVER_OFF
