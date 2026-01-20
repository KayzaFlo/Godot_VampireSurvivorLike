extends Timer

@export var enemy : PackedScene

func _on_timeout() -> void:
	pass
	#var children = get_children()
	#if children.size() > 0:
		#var random_child = children.pick_random()
		#var e = enemy.instantiate()
		#e.position = random_child.global_position
		##e.position = Vector2(randf() * 320, randf() * 180)
		#random_child.add_child(e)
