extends StateBase


func on_process(delta) -> void:
	controlled_node._animation.play("walk")
	controlled_node.velocity.z = controlled_node._speed * controlled_node._DIRECTION * delta
	controlled_node.move_and_slide()


func _on_detect_plants_area_entered(area: Area3D) -> void:
	state_machine.change_to("ZombieStateAttack")
	controlled_node._plant = area.get_parent()
	controlled_node._attack_plant()
