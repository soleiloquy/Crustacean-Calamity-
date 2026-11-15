extends CharacterBody2D

func _physics_process(_delta): 
	var input_direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = input_direction * 400
	if velocity != Vector2.ZERO: 
		$anim.play("walk") 
	else: 
		$anim.play("idle")
	move_and_slide()
