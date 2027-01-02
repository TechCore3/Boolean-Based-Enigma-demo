extends CharacterBody2D

@onready var wall_left: RayCast2D = $wall_left
@onready var wall_right: RayCast2D = $wall_right
var flutters_left = 0
const SPEED = 100.0
const JUMP = -500.0 / 1.5
const GRAVITY = 1200.0
const CLIMB = -50.0
var climbing = false
func _ready():
	add_to_group("player")
func _physics_process(delta):
	#if Input.is_action_just_pressed("interact") and Globals.can_interact == true:
	#	_initiate_dialog()
	var touching_wall = wall_left.is_colliding() or wall_right.is_colliding()
	if Globals.text_box_control_visible == true:
		return
	if not climbing:
		velocity.y += GRAVITY * delta
	var dir = Input.get_axis("ui_left", "ui_right")

	if dir == 1:
		Globals.player_dir = "left"
	elif dir == -1:
		Globals.player_dir = "right"
	if is_on_floor() and Input.is_action_just_pressed("jump"):
		velocity.y = JUMP
		if dir != 0:
			$AnimatedSprite2D.flip_h = dir < 0
			$AnimatedSprite2D.play("jumpside")
		else:
			$AnimatedSprite2D.play("jump")
	var dir_vertical = Input.get_axis("ui_down", "ui_up")
	if touching_wall and Input.is_action_pressed("climb"):
		velocity.y = 0
		climbing = true
		$AnimatedSprite2D.play("climb")
		$AnimatedSprite2D.pause()
		if dir_vertical != 0:
			$AnimatedSprite2D.play("climb")
			velocity.y = dir_vertical * CLIMB
	else: 
		climbing = false
		
	if not climbing:
		velocity.x = dir * SPEED
	move_and_slide()
	if is_on_floor() and velocity.x == 0:
		$AnimatedSprite2D.play("idle")
	if dir != 0 and is_on_floor():
		$AnimatedSprite2D.flip_h = dir < 0
		$AnimatedSprite2D.play("walk")

		

	
