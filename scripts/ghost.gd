extends Enemy

enum States {IDLE, MOVE_RANDOM, MOVE_TARGET}
var behaviourState : States = States.IDLE

var waitDelay : float = 0.0

func _process(delta):
	if player == null :
		printerr("player is null !", self)
		return

	match behaviourState:
		States.IDLE:
			waitDelay -= delta
			if (waitDelay < 0) :
				behaviourState = States.MOVE_RANDOM
				nav_agent.target_position = Vector2(
					global_position.x + randf_range(-20, 20),
					global_position.y + randf_range(-20, 20))

		States.MOVE_RANDOM:
			if nav_agent.is_navigation_finished():
				behaviourState = States.IDLE
				waitDelay = randf_range(2, 4)

		States.MOVE_TARGET:
			nav_agent.target_position = player.global_position



func _on_detect_area_body_entered(body: Node2D) -> void:
	behaviourState = States.MOVE_TARGET
