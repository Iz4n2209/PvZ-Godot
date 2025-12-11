extends BasePlant

enum {IDLE, ATTACK}

@export var animacion : AnimationPlayer
@onready var _ray: RayCast3D = $RayCast3D
@onready var _shoot_timer: Timer = $Timer
@onready var _pea_scene : PackedScene = preload("res://scenes/entities/pea.tscn")
@onready var _marker: Marker3D = $Marker3D
var _fire_rate : float = 1.35
var _current_state = IDLE
var _previous_state = null
var _pea_position_offset : Vector3 = Vector3(-0.20, 0.55, 0)
signal shoot

func _ready():
	_health = 600
	rotation.z = deg_to_rad(20)
	_shoot_timer.one_shot = true
	_shoot_timer.wait_time = _fire_rate

func _process(delta: float) -> void:
	super._process(delta)
	match _current_state:
		IDLE:
			_animation.play("idle")
		ATTACK: 
			_animation.play("attack")
			
	_previous_state = _current_state
	
	if _ray.is_colliding() && !drag:
		var target = _ray.get_collider()
		if _shoot_timer.is_stopped():
			_current_state = ATTACK
			_shoot_timer.start()
			_shoots()
			emit_signal("shoot")
	else:
		_current_state = IDLE
		_shoot_timer.stop()


func _shoots():
	var pea = _pea_scene.instantiate()
	pea.global_transform = _marker.global_transform
	#pea.position = position + _pea_position_offset
	get_parent().add_child(pea)
