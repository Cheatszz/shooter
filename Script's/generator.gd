extends Node2D

var fahh = 0
var star
func _ready() -> void:
	star = preload("res://Scene's/enemy.tscn")

func timeout() -> void:
	fahh += 0.1
	var enemy = star.instantiate()
	enemy.position = Vector2(
		1200,
		randf_range(50, 600)
	)
	add_child(enemy)
	$Timer.wait_time -= fahh
