extends CharacterBody2D


@export var move_speed = 200

var dead = false

func _ready() -> void:
	var ray_cast2d = $RayCast2D


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if Input.is_action_just_pressed("restart"):
		restart()
	
	if Input.is_action_just_pressed("exit"):
		get_tree().quit()
	
	global_rotation = global_position.direction_to(get_global_mouse_position()).angle() + PI/2.0


func restart() -> void:
	get_tree().reload_current_scene()
