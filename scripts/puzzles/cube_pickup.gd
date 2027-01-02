extends Area2D

var player_near = false
func _ready():
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	add_to_group("none")
	
	
func _on_body_entered(body: Node2D):
	if body.is_in_group("player"):
		player_near = true
func _on_body_exited(body: Node2D):
	if body.is_in_group("player"):
		player_near = false
		Globals.cube_is_picked_up = false

func _process(_a):
	if player_near and Input.is_action_just_pressed("interact"):
		Globals.cube_is_picked_up = not Globals.cube_is_picked_up
