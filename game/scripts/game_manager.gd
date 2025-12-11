extends Node

# offset
var centered_offset : Vector3 = Vector3(0.25, 0, 0)

# cursor
var _show_plant_on_cursor = false
var _preview_plant : Node3D

# gestión
const SUN_START : int = 500
var sun : int
var _plant_selected : PackedScene
var _cost_plant_selected : int = 0

# zombies
var _time_to_start_zombies : float = 0.0  
signal zombies_start


# sonido
signal ui_effect(name : String)
signal event_effect(name : String)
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
	emit_signal("event_effect", "zombies_coming")

func _process(delta: float) -> void:
	pass


func crear_preview(plant : PackedScene):
		if _preview_plant:
			_preview_plant.queue_free()
		_preview_plant = plant.instantiate()
		_preview_plant.drag = true
		add_child(_preview_plant)


func seleccionar_planta(cost : int, plant : PackedScene, reloading : bool):
	if sun < cost || reloading:
		emit_signal("ui_effect", "deny")
		emit_signal("not_enough_sun")
	else:
		_plant_selected = plant
		_cost_plant_selected = cost
		_show_plant_on_cursor = true
		crear_preview(_plant_selected)
		emit_signal("ui_effect", "seed")
		emit_signal("ui_effect", "seed")
			


func _gestionar_soles(amount : int) -> void:
	sun = max(0, sun + amount)
	emit_signal("descontar_soles", sun)


func colocar_planta_en_casilla(area: Area3D):
	if area.ocupado && _plant_selected:
		emit_signal("ui_effect", "deny")
	elif _plant_selected:
		var planta = _plant_selected.instantiate()
		planta.global_transform.origin = area.global_transform.origin + centered_offset
		area.get_parent().add_child(planta)
		area.ocupado = true
		planta.tile = area
		emit_signal("ui_effect", "plant")
		emit_signal("planted", _plant_selected)
		_gestionar_soles(-_cost_plant_selected)
		
		if _preview_plant:
			_preview_plant.queue_free()
			_preview_plant = null
		
		_plant_selected = null
		emit_signal("clicked")


func recoger_soles(sol : Area3D):
	emit_signal("ui_effect", "sun_pickup")
	_gestionar_soles(sol.value)
	emit_signal("clicked")
	sol.queue_free()
