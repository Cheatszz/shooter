extends CharacterBody2D

var hp = 5
var star

const SPEED = 300.0

func _ready() -> void:
	star = preload("res://Scene's/shot.tscn")

func _physics_process(delta: float) -> void:
	velocity.x = 0
	velocity.y = 0
	
	if Input.is_action_pressed("ui_left"):
		velocity.x = -1*SPEED
	if Input.is_action_pressed("ui_right"):
		velocity.x = 1*SPEED
	if Input.is_action_pressed("ui_up"):
		velocity.y = -1*SPEED
	if Input.is_action_pressed("ui_down"):
		velocity.y = 1*SPEED
	
	move_and_slide()
	
	if Input.is_action_just_pressed("ui_accept"):
		var shot = star.instantiate()
		shot.position.y = position.y
		shot.position.x = position.x + 50
		get_parent().add_child(shot)
