extends Area2D

var velocity = 600

func _process(delta):
	position.x += velocity * delta
	if position.x > 1200:
		queue_free()

func entered(a):
	if a.is_in_group("Enemy's"):
		a.bomb()
		queue_free()
