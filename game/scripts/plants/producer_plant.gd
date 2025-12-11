extends BasePlant
class_name ProducerPlant

var _sun_scene : PackedScene = preload("res://scenes/entities/sun.tscn")
var _cooldown : float
var _offset : Vector3
var _fresh : bool 
var _fresh_time : float
@onready var _produce_timer : Timer = $Timer

func _ready() -> void:
	_fresh = true
	_offset = Vector3(0.5, 1.5, -0.5)
	_produce_timer.wait_time = _fresh_time
	if !drag:
		_produce_timer.start()

func _on_timer_timeout() -> void:
	if _fresh:
		_fresh = false
		_produce_timer.wait_time = _cooldown
	_produce_sun()

func _produce_sun() -> void:
	var sun = _sun_scene.instantiate()
	sun.add_to_group("soles")
	sun.time_to_pick_up = 10.0
	sun.position = position + _offset
	get_parent().add_child(sun)
