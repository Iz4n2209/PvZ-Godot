extends ProducerPlant

func _ready() -> void:
	_fresh_time = randf_range(6.0, 13.0)
	_cooldown = 30.0
	rotation.x = deg_to_rad(20)
	rotation.y = deg_to_rad(-90)
	_health = 600
	super._ready()
