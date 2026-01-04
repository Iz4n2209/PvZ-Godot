extends BasePlant
class_name OffensivePlant

@onready var ray: RayCast3D = $RayCast3D
var ray_length : float
@onready var _attack_timer: Timer = $Timer
@onready var _proyectile : Node
@onready var marker: Marker3D = $Marker3D
var attack_rate : float
var enemy_detected : bool
signal attack

func _ready():
	_proyectile = null
	_attack_timer.wait_time = attack_rate
	_attack_timer.timeout.connect(_attack)
	enemy_detected = false

func _detect_enemy() -> void:
	if ray.is_colliding() && !drag:
		enemy_detected = true
		if _attack_timer.is_stopped():
			_attack_timer.start()
	else:
		enemy_detected = false
		_attack_timer.stop()

func _attack() -> void:
	emit_signal("attack")
