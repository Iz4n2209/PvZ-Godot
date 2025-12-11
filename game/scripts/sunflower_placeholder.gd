extends BasePlant

var _sun_scene : PackedScene = preload("res://scenes/entities/sun.tscn")
var _fresh_out : float = randf_range(6.0, 13.0)
var _cooldown : float = 30.0
var _offset : Vector3 = Vector3(0.5, 1.5, -0.5)
@onready var _timer : Timer = $Timer

func _ready() -> void:
	rotation.x = deg_to_rad(20)
	super._ready()
	_health = 600
	rotation.y = deg_to_rad(-90)
	_timer.one_shot = true
	_timer.wait_time = _fresh_out
	if !drag:
		_timer.start()

func _process(delta: float) -> void:
	if !_animation.is_playing():
		_animation.play("normal")

func _on_timer_timeout() -> void:
	_give_sun()
	_timer.one_shot = false
	_timer.wait_time = _cooldown
	_timer.start()


func _give_sun() -> void:
	_animation.play("give a sun")
	var sun = _sun_scene.instantiate()
	sun.add_to_group("soles")
	sun.time_to_pick_up = 10.0
	sun.position = position + _offset
	get_parent().add_child(sun)
