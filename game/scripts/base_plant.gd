extends Node3D
class_name BasePlant

var health : int = 600
var drag : bool = false

@onready var animation : AnimationPlayer = $AnimationPlayer
@onready var tile = null


func take_damage(amount: int) -> bool:
	health -= amount
	if health <= 0:
		die()
		return true
	return false

func die() -> void:
	queue_free()
	if tile != null:
		tile.ocupado = false
		tile = null
