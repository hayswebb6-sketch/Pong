extends CharacterBody2D

var speed=350

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var SCREEN_WIDTH = get_viewport_rect().size.x
	var SCREEN_HEIGHT = get_viewport_rect().size.y	
	#Checks for user input and adds/subtracts y position
	if Input.is_key_pressed(KEY_W):
		position.y-=speed*delta
		
	if Input.is_key_pressed(KEY_S):
		position.y+=speed*delta
		
	#Makes it so users can't go outside boundrey
	position.y = clampf(position.y, 112.75, SCREEN_HEIGHT-112.75)
