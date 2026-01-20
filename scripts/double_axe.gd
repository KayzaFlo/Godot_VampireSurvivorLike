extends Node2D

@export var speed : float = 180

func _process(delta) -> void:
	rotate(deg_to_rad(speed) * delta)

func _on_body_entered(body: Node2D) -> void:
	body.queue_free()
