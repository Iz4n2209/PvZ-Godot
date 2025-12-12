extends StateBase

func on_process(delta) -> void:
	if controlled_node.animation.current_animation != "give a sun":
		controlled_node.animation.play("give a sun")
	state_machine.change_to("SunflowerStateIdle")
