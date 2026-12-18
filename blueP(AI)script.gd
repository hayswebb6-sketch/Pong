extends CharacterBody2D


@onready var ball = $"../Ball_main"
var speed=200

func _physics_process(delta: float) -> void:
	var ball_pos=ball.position.y
	if ball_pos>position.y:
		position.y+=speed*delta
	elif ball_pos<position.y:
		position.y-=speed*delta
	position.y = clampf(position.y, 110, 533)
