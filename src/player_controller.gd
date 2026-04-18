extends CharacterBody2D;

func _physics_process(delta: float) -> void:
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	if direction != Vector2.ZERO:
		velocity = direction * 16.0
	else:
		velocity = Vector2.ZERO
		
	move_and_slide()
