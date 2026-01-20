extends CharacterBody2D

@export var speed = 400 # How fast the player will move (pixels/sec).

func _process(delta):
	var direction = Vector2.ZERO # The player's movement vector.
	direction.x = Input.get_axis("move_left", "move_right")
	direction.y = Input.get_axis("move_up", "move_down")
	
	if direction.length() > 0.1 :
		direction = direction.normalized()
		velocity = direction * speed
	else :
		velocity = velocity * 0.9
	
	move_and_slide()
