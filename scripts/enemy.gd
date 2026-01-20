extends CharacterBody2D

class_name Enemy

@export var speed = 10
var player : CharacterBody2D

@onready var nav_agent = $NavigationAgent2D

func _ready():
	player = get_tree().root.find_child("Player", true, false)

func _physics_process(delta: float) -> void:
	if nav_agent.is_navigation_finished():
		return
	var next_position = nav_agent.get_next_path_position()
	var direction = (next_position - global_position).normalized()
	velocity = direction * speed
	move_and_slide()
