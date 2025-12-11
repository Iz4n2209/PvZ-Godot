extends StateBase

func on_process(delta) -> void:
	if controlled_node._animation.current_animation != "give a sun":
		controlled_node._animation.play("give a sun")
	state_machine.change_to("SunflowerStateIdle")
