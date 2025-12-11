extends StateBase

func on_process(delta) -> void:
	if !controlled_node._animation.is_playing() && !controlled_node.drag:
		controlled_node._animation.play("idle")

func _on_peashooter_attack() -> void:
	state_machine.change_to("PeashooterStateAttack")
