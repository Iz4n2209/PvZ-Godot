extends StateBase

func on_process(delta) -> void:
	if !controlled_node._enemy_detected:
		state_machine.change_to("PeashooterStateIdle")
		return 
	
	if controlled_node._animation.current_animation != "attack":
		controlled_node._animation.play("attack")
