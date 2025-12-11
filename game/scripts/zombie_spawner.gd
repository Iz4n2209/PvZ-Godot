extends Node3D

@onready var _zombie_scene : PackedScene = preload("res://scenes/entities/zombie.tscn") 
@onready var _map = $"../Map"
@onready var _timer: Timer = $Timer
var _lanes : int 
var _spawn_offset = GameManager.centered_offset + Vector3(0,0,-8)
var _spawn_rate : float = randf_range(10.0, 15.0)


func _ready() -> void:
	GameManager.connect("zombies_start", _timer.start)
	_lanes = _map.ROWS
	_timer.wait_time = 0
	_timer.one_shot = true
	_timer.connect("timeout", _spawn_zombie)

func _on_timer_timeout() -> void:
	_timer.one_shot = false
	_timer.wait_time = _spawn_rate
	_timer.start()


func _spawn_zombie() -> void:
	var zombie = _zombie_scene.instantiate()
	var row = randi() % _lanes
	var col = 0
	
	var start_tile = _map.get_tile(row, col)
	
	zombie.global_transform.origin = start_tile.global_transform.origin + _spawn_offset
	
	get_parent().add_child(zombie)
	
