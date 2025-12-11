extends StateBase


func on_process(delta) -> void:
	controlled_node._animation.play("attack")
	controlled_node.velocity.z = 0.0
	controlled_node.move_and_slide()


func _on_detect_plants_area_exited(area: Area3D) -> void:
	state_machine.change_to("ZombieStateWalk")
	controlled_node._plant = null
	controlled_node.emit_signal("effect", "eated")
