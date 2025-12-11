extends Camera3D

@export var _ray_length : float = 1000
@onready var _ray = $RayCast3D

func _ready() -> void: 
	look_at(Vector3(-1, 0, -2), Vector3.UP)
	
func _process(delta: float) -> void:
	if GameManager._show_plant_on_cursor and GameManager._preview_plant:
		var mouse_pos = get_viewport().get_mouse_position()
		var ray_origin = project_ray_origin(mouse_pos)
		var ray_direction = project_ray_normal(mouse_pos)
		
		# Ecuacion de la recta vectorial
		# Vista en teoría sesión 6, transparencia 21
		GameManager._preview_plant.global_transform.origin = ray_origin + ray_direction * 1

func _handle_collision(objeto : Area3D):
		if objeto.is_in_group("casilla"):
			GameManager.colocar_planta_en_casilla(objeto)
		if objeto.is_in_group("soles"):
			GameManager.recoger_soles(objeto)

func _input(event: InputEvent):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var mouse_pos = get_viewport().get_mouse_position()
		_ray.global_position = project_ray_origin(mouse_pos) 
		_ray.target_position = project_local_ray_normal(mouse_pos) * _ray_length
		_ray.force_raycast_update()
		
		if _ray.is_colliding():
			var objeto = _ray.get_collider()
			if objeto is Area3D:
				_handle_collision(objeto)
