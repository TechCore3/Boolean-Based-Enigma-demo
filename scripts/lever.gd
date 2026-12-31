extends Area2D

var value #bool
var player_near = false
func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	
	
func _on_body_entered(body: Node2D):
	if body.is_in_group("player"):
		Globals.can_interact = true
		player_near = true
func _on_body_exited(body: Node2D):
	if body.is_in_group("player"):
		Globals.can_interact = false
		player_near = false

func _process(_a):
	if player_near and Input.is_action_just_pressed("interact"):
		if value == null or value == false:
			value = true
			$TextureRect.texture = Globals.LEVER_ON
			return
		if value == true:
			value = false
			$TextureRect.texture = Globals.LEVER_OFF

func _check_value():
	return value #we cant know if it is null or bool until we open this box.
