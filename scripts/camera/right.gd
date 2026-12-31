extends Area2D

@onready var leftbox = $"../left/CollisionShape2D"

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D):
	if body.is_in_group("player"):
		var parent := get_parent() as Node2D
		parent.global_position.x += 192 * 2
		leftbox.set_deferred("disabled", true)
		await get_tree().create_timer(1).timeout
		leftbox.set_deferred("disabled", false)
		
