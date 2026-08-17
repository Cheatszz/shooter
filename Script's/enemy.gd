extends Area2D

var velocity = Vector2(0, 0)
func _ready():
	velocity.x = randf_range(-400, -120)
	velocity.y = randf_range(-60, 60)

func _process(delta):
	position += velocity * delta
	
	if position.x < -100:
		queue_free()

func bomb():
	$CollisionShape2D.disabled = true
	$AnimatedSprite2D.play("bomb")
	await  $AnimatedSprite2D.animation_finished
	queue_free()

func entered(body: Node2D) -> void:
	if body.name == "Player":
		body.hp -= 1
		bomb()
