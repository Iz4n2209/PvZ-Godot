extends Node3D
class_name BasePlant

var _health : int = 600
var drag : bool = false

@onready var _animation : AnimationPlayer = $AnimationPlayer
@onready var tile = null

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	if !_animation.is_playing() and !drag:
		_animation.play("idle")

func take_damage(amount: int) -> void:
	_health -= amount
	if _health <= 0:
		die()

func die() -> void:
	queue_free()
	if tile != null:
		tile.ocupado = false
		tile = null
