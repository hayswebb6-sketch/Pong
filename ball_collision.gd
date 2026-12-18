extends CharacterBody2D

var speed=400
var red_wins=0
var blue_wins=0
var game_over=false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	velocity=Vector2(1,1).normalized()*speed

func _physics_process(delta: float) -> void:
	if game_over:
		return
	var winner=get_winner()
	$"../UI/Score".text="%s - %s"%[red_wins,blue_wins]
	var collision=move_and_collide(velocity*delta)
	if collision:
		velocity=velocity.bounce(collision.get_normal())
	if position.y>648 or position.y<0:
		velocity.y*=-1
	if winner=="red":
		red_wins+=1
	elif winner=="blue":
		blue_wins+=1
	
		
func get_winner()->String:
	if position.x>1151:
		$"../UI/ResetButton".visible=true
		game_over=true
		return "red"
	elif position.x<1:
		$"../UI/ResetButton".visible=true
		game_over=true
		return "blue"
	else:
		return ""
func reset_ball_pos():
	position = Vector2(576, 325)
	velocity=Vector2(1,1).normalized()*speed

func _on_button_pressed() -> void:
	$"../UI/ResetButton".visible=false
	reset_ball_pos()
	game_over=false
