extends CharacterBody2D


func _physics_process(_delta): 
	var input_direction = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = input_direction * 400
	if velocity != Vector2.ZERO: 
		$anim.play("walk") 
	else: 
		$anim.play("idle")
	move_and_slide()
	


func _on_area_2d_area_entered(area: Area2D):
	if area.is_in_group("titlescreen"): 
		get_tree().change_scene_to_file("res://scene library/scene1.tscn")
	if area.is_in_group("door"): 
		get_tree().change_scene_to_file("res://scene library/scene2.tscn")  
	if area.is_in_group("fireplace"): 
		get_tree().change_scene_to_file("res://scene library/scene3.tscn")
	if area.is_in_group("exit1"): 
		get_tree().change_scene_to_file("res://scene library/scene4.tscn")
	if area.is_in_group("terrarium"):
		get_tree().change_scene_to_file("res://scene library/scene5.tscn")
	if area.is_in_group("exit2"):
		get_tree().change_scene_to_file("res://scene library/scene6.tscn")
	if area.is_in_group("cupboard"): 
		get_tree().change_scene_to_file("res://scene library/scene7.tscn")
	if area.is_in_group("exit3"):
		get_tree().change_scene_to_file("res://scene library/scene8.tscn")
	if area.is_in_group("bathtub"): 
		get_tree().change_scene_to_file("res://scene library/scene9.tscn")
	if area.is_in_group("exit4"): 
		get_tree().change_scene_to_file("res://scene library/scene10.tscn")


		
