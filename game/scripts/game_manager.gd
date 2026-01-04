extends Node

# offset
var centered_offset : Vector3 = Vector3(0.25, 0, 0)

# cursor
var show_plant_on_cursor = false
var preview_plant : Node3D

# gestión
const SUN_START : int = 500
var sun : int
var _plant_selected : PackedScene
var _cost_plant_selected : int = 0

# zombies
var _time_to_start_zombies : float = 0.0  
signal zombies_start

# señales
signal descontar_soles(sun_cantity : int)
signal clicked
signal not_enough_sun
signal planted(plant : PackedScene)

func _ready():
	sun = SUN_START
	var timer_zombies = Timer.new()
	timer_zombies.wait_time = _time_to_start_zombies
	timer_zombies.one_shot = true
	add_child(timer_zombies) 
	timer_zombies.start()
	timer_zombies.connect("timeout", _on_timer_zombies_timeout)

func _on_timer_zombies_timeout():
	emit_signal("zombies_start")
	AudioManager.alarm_play("zombies_coming")

func crear_preview(plant : PackedScene):
		if preview_plant:
			preview_plant.queue_free()
		preview_plant = plant.instantiate()
		preview_plant.drag = true
		add_child(preview_plant)

func seleccionar_planta(cost : int, plant : PackedScene, reloading : bool):
	if sun < cost || reloading:
		AudioManager.user_play("deny")
		emit_signal("not_enough_sun")
	else:
		_plant_selected = plant
		_cost_plant_selected = cost
		show_plant_on_cursor = true
		crear_preview(_plant_selected)
		AudioManager.user_play("seed")
			

func colocar_planta_en_casilla(area: Area3D):
	if area.taken && _plant_selected:
		AudioManager.user_play("deny")
	elif _plant_selected:
		var planta = _plant_selected.instantiate()
		planta.global_transform.origin = area.global_transform.origin + centered_offset
		area.get_parent().add_child(planta)
		area.taken = true
		planta.tile = area
		AudioManager.user_play("plant")
		emit_signal("planted", _plant_selected)
		_gestionar_soles(-_cost_plant_selected)
		
		if preview_plant:
			preview_plant.queue_free()
			preview_plant = null
		
		_plant_selected = null
		emit_signal("clicked")

func _gestionar_soles(amount : int) -> void:
	sun = max(0, sun + amount)
	emit_signal("descontar_soles", sun)

func recoger_soles(sol : Area3D):
	AudioManager.user_play("sun_pickup")
	_gestionar_soles(sol.value)
	emit_signal("clicked")
	sol.queue_free()
