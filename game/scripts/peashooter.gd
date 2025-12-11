extends OffensivePlant

@export var animacion : AnimationPlayer
@onready var _pea_scene : PackedScene = preload("res://scenes/entities/pea.tscn")

func _ready():
	ray_length = 10.0
	_ray.target_position = Vector3(0.0, 0.0, -1.0) * ray_length
	_health = 600
	_attack_rate = 1.35
	rotation.z = deg_to_rad(20)
	super._ready()

func _process(delta: float) -> void:
	super._process(delta)

#	match _current_state:
#		IDLE:
#			_animation.play("idle")
#		ATTACK: 
#			_animation.play("attack")
#			
#	_previous_state = _current_state
#	
	_detect_enemy()

func _attack() -> void:
	super._attack()
	_proyectile = _pea_scene.instantiate()
	_proyectile.global_transform = _marker.global_transform
	get_parent().add_child(_proyectile)
