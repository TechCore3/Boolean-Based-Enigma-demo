extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -400.0

@onready var player = get_node("../player")

func _ready():
	add_to_group("cube")
func _physics_process(delta: float) -> void:
	if Globals.cube_is_picked_up:
		if Globals.player_dir == "none":
			global_position = player.global_position + Vector2(0, -40)
		elif Globals.player_dir == "left":
			global_position = player.global_position + Vector2(30, -10)
		elif Globals.player_dir == "right":
			global_position = player.global_position + Vector2(-30, -10)

	if Globals.is_touching_button:
		velocity = Vector2.ZERO   
	elif not Globals.cube_is_picked_up:
		if not is_on_floor():
			velocity += get_gravity() * delta
		velocity.x = move_toward(velocity.x, 0, SPEED * delta)

	move_and_slide()


	print(Globals.is_touching_button)
