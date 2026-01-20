extends CharacterBody2D

@export var speed : float = 20.0

func _physics_process(delta: float) -> void:
	velocity = transform.x * speed
	
	var collision = move_and_collide(velocity * delta)
	
	if collision :
		queue_free()
