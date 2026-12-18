extends CharacterBody2D

var speed=200

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#Checks for user input and adds/subtracts y position
	if Input.is_key_pressed(KEY_A):
		position.y-=speed*delta
		
	if Input.is_key_pressed(KEY_D):
		position.y+=speed*delta
		
	#Makes it so users can't go outside boundrey
	position.y = clampf(position.y, 110, 533)
