extends CharacterBody2D

var max_speed = 100
var last_direction = Vector2.ZERO

func _physics_process(delta):
	var direction = Input.get_vector("move_left","move_right","move_up","move_down")
	velocity = max_speed *	direction
	
	if direction.length() > 0:
		last_direction = direction	
	move_and_slide()
