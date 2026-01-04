extends Area3D

var _speed : float
var _direction : int
var _speed_rot_x : float
var _speed_rot_y : float
var damage : int

func _ready():
	add_to_group("proyectil")
	_speed = 2.5
	_direction = -1
	_speed_rot_x = randf_range(2.0, 4.0)
	_speed_rot_y = randf_range(2.0, 4.0)
	damage = 10

func _process(delta: float) -> void:
	position.z += _speed * _direction * delta
	rotation.x += _speed_rot_x * delta
	rotation.y += _speed_rot_y * delta

func _on_area_entered(area: Area3D) -> void:
	if !area.is_in_group("proyectil"):
		queue_free()

func _on_visible_on_screen_notifier_3d_screen_exited() -> void:
	queue_free()
