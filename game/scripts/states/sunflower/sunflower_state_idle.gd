extends StateBase

func on_process(delta) -> void:
	if !controlled_node.animation.is_playing() && !controlled_node.drag:
		controlled_node.animation.play("normal")

func _on_timer_timeout() -> void:
	state_machine.change_to("SunflowerStateProducing")
