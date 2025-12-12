extends StateBase

func on_process(delta) -> void:
	if !controlled_node.enemy_detected:
		state_machine.change_to("PeashooterStateIdle")
		return 
	
	if controlled_node.animation.current_animation != "attack":
		controlled_node.animation.play("attack")
