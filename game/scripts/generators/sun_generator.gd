extends Node3D

var _sun_scene : PackedScene = preload("res://scenes/entities/sun.tscn")
var _spawn_y : float = 10.0
var _next_time = randf_range(5.0, 8.0)
var _map_width: float
var _map_long: float
var _center : Vector3

func _ready() -> void:
	$Timer.wait_time = _next_time

func spawn_sun():
	var sun = _sun_scene.instantiate()
	sun.time_to_pick_up = 7.0
	var pos_x = randf_range(_center.x - _map_width/2 , _center.x + _map_width/2)
	var pos_z = randf_range(_center.z - _map_long/2, _center.z + _map_long/2)
	sun.position = Vector3(pos_x, _spawn_y, pos_z)
	get_parent().add_child(sun)

func _start_timer():
	$Timer.start()

func _on_timer_timeout() -> void:
	spawn_sun()
	_start_timer()

func _on_map_map_ready(map_width: float, map_long: float, center : Vector3) -> void:
	_map_width = map_width
	_map_long = map_long
	_center = center
	_start_timer()
