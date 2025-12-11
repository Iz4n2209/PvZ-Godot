extends BasePlant
class_name OffensivePlant

@onready var _ray: RayCast3D = $RayCast3D
var ray_length : float
@onready var _attack_timer: Timer = $Timer
@onready var _proyectile : Node
@onready var _marker: Marker3D = $Marker3D
var _attack_rate : float
signal attack

func _ready():
	_proyectile = null
	_attack_timer.wait_time = _attack_rate
	_attack_timer.timeout.connect(_attack)

func _detect_enemy() -> void:
	if _ray.is_colliding() && !drag:
		if _attack_timer.is_stopped():
			## _current_state = ATTACK
			_attack_timer.start()
	else:
		## _current_state = IDLE
		_attack_timer.stop()

func _attack() -> void:
	emit_signal("attack")
