extends Enemy

enum States {IDLE, MOVE_TARGET, ATK_AOE, ATK_SHOOT}

var behaviourState : States = States.IDLE

var waitDelay : float = 0.0

var attackDelay : float = 2.0

@export var shootRate : float = 0.1
var shootDelay : float = 0.0
@export var shootAmount : int = 5
var shootShot : int = 0

@export var projectile : PackedScene

@export var aoeAlert : Node2D
@export var aoeArea2D : Node2D
var aoeDuration = 1.0

@export var distanceToAttack = 100

func _process(delta):
	if player == null :
		printerr("player is null !", self)
		return
	
	match behaviourState:
		States.IDLE:
			pass
		States.MOVE_TARGET:
			nav_agent.target_position = player.global_position
			attackDelay -= delta
			if attackDelay < 0 :
				if player.global_position.distance_to(global_position) > distanceToAttack :
					behaviourState = States.ATK_SHOOT
				else :
					nav_agent.target_position = global_position
					behaviourState = States.ATK_AOE
				attackDelay = randf_range(3, 5)

		States.ATK_AOE :
			if aoeArea2D.scale.x >= 1 :
				aoeDuration -= delta
				if aoeDuration <= 0 :
					aoeDuration = 1.0
					aoeAlert.scale = Vector2.ZERO
					aoeArea2D.scale = Vector2.ZERO
					behaviourState = States.MOVE_TARGET
			aoeAlert.scale += Vector2.ONE * delta
			if aoeAlert.scale.x >= 1 :
				aoeAlert.scale = Vector2.ONE
				aoeArea2D.scale = Vector2.ONE
		States.ATK_SHOOT :
			if shootDelay < shootRate :
				shootDelay += delta
			else :
				shootDelay = 0
				shootShot += 1
				
				var p = projectile.instantiate()
				p.position = global_position
				p.look_at(player.global_position)
				var spread = deg_to_rad(10)  # 10 degrees of spread
				p.rotation += randf_range(-spread, spread)

				get_tree().current_scene.add_child(p)
			
			if shootShot >= shootAmount :
				behaviourState = States.MOVE_TARGET
				shootShot = 0

func _on_detect_area_body_entered(body: Node2D) -> void:
	if behaviourState == States.IDLE :
		behaviourState = States.MOVE_TARGET
