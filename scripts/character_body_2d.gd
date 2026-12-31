extends CharacterBody2D

var flutters_left = 0
const SPEED = 100.0
const JUMP = -500.0 / 1.5
const GRAVITY = 1200.0


func _ready():
	add_to_group("player")
func _physics_process(delta):
	#if Input.is_action_just_pressed("interact") and Globals.can_interact == true:
	#	_initiate_dialog()
	if Globals.text_box_control_visible == true:
		return
	velocity.y += GRAVITY * delta
	var dir = Input.get_axis("ui_left", "ui_right")
	if is_on_floor() and Input.is_action_just_pressed("jump"):
		velocity.y = JUMP
		if dir != 0:
			$AnimatedSprite2D.flip_h = dir < 0
			$AnimatedSprite2D.play("jumpside")
		else:
			$AnimatedSprite2D.play("jump")

	velocity.x = dir * SPEED
	move_and_slide()
	if is_on_floor() and velocity.x == 0:
		$AnimatedSprite2D.play("idle")
	if dir != 0 and is_on_floor():
		$AnimatedSprite2D.flip_h = dir < 0
		$AnimatedSprite2D.play("walk")

		

	
