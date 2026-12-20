extends CharacterBody2D

#Dont know why this took so long

@onready var ball = $"../Ball_main"
var speed=350

func _physics_process(delta: float) -> void:
	var SCREEN_WIDTH = get_viewport_rect().size.x
	var SCREEN_HEIGHT = get_viewport_rect().size.y	
	var PADDLE_CENTER=position.y-35
	#VAIRABLES
	var ball_pos=ball.position
	var inbetween=Vector2(position.x+225, position.y-35)-ball_pos
	if ball.velocity.x==0:
		return
	var time=abs(inbetween.x/ball.velocity.x)
	var prediction=ball.velocity.y*time
	var final_coor=ball_pos.y+prediction
	var remainder=0.0
	
	if final_coor<0:
		remainder=final_coor
	elif final_coor>648:
		remainder=final_coor-SCREEN_HEIGHT
	
	var reflection=final_coor-remainder*2
		
	if PADDLE_CENTER>reflection:
		position.y-=speed*delta
	elif PADDLE_CENTER<reflection:
		position.y+=speed*delta
	
	#Makes it so AI can't go outside boundrey
	position.y = clampf(position.y, 112.75-35, SCREEN_HEIGHT-112.75+35)
