extends Area3D

@onready var animation = $AnimatedSprite3D
@onready var collision = $CollisionShape3D
@onready var timer = $Timer
var _falling : bool = true
var _speed : float = 1.0
var value : int = 50
var time_to_pick_up : float = 7.0
var time : float = 0.0
var speed : float = 5.0

func _ready():
	add_to_group("soles")
	animation.fixed_size = true
	
func _process(delta):
	animation.play("default")
	
	## para evitar coger soles mientras tenemos seleccionada una planta
	if GameManager._plant_selected != null:
		collision_layer &= ~(1 << 0)
	else:
		collision_layer |= (1 << 0)
		
	if _falling:
		position.y -= _speed * delta
	
	if !timer.is_stopped() && timer.time_left < 3.0:
		animation.transparency = (sin(time * speed) + 1.0) * 0.5
		time += delta

func _on_area_entered(area: Area3D) -> void:
	if area.is_in_group("casilla"):
		_falling = false
		timer.wait_time = time_to_pick_up
		timer.start()

func _on_timer_timeout() -> void:
	queue_free()
