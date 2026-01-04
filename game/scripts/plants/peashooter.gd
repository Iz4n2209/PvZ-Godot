extends OffensivePlant

@export var animacion : AnimationPlayer
@onready var _pea_scene : PackedScene = preload("res://scenes/entities/pea.tscn")

func _ready():
	ray_length = 10.0
	ray.target_position = Vector3(0.0, 0.0, -1.0) * ray_length
	health = 600
	attack_rate = 1.35
	rotation.z = deg_to_rad(20)
	super._ready()

func _process(delta: float) -> void:	
	_detect_enemy()

func _attack() -> void:
	super._attack()
	_proyectile = _pea_scene.instantiate()
	_proyectile.global_transform = marker.global_transform
	get_parent().add_child(_proyectile)
