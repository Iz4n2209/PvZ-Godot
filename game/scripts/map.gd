extends Node3D

const ROWS : int = 5
const COLUMNS : int = 9

@onready var _casilla_scene = preload("res://scenes/map/tile.tscn")

var grid = []

var map_width : float = 0.0
var map_length : float = 0.0

signal map_ready(map_width : float, map_long : float, center : Vector3)

func _ready() -> void:
	_crear_mapa()
	_generate_frontline(get_tile(ROWS/2, 6))
	emit_signal("map_ready", map_width, map_length, global_transform.origin)

func _crear_mapa():
	grid.clear()
	
	var mesh = _casilla_scene.instantiate().get_node("MeshInstance3D")
	var aabb = mesh.mesh.get_aabb()
	var tile_width = aabb.size.x
	var tile_length = aabb.size.z
	mesh.queue_free()
	
	_calculate_map_size(tile_width, tile_length)
	
	var width_distance_origins = (ROWS - 1) * tile_width
	var length_distance_origins = (COLUMNS - 1) * tile_length
	
	for i in range(ROWS):
		grid.append([])
		
		for j in range(COLUMNS):
			var casilla = _casilla_scene.instantiate()
			
			casilla.fila = i
			casilla.columna = j
			
			_asignar_colores(casilla, i, j)
			
			casilla.global_transform.origin = Vector3(
				i * tile_width - width_distance_origins / 2,
				0,
				j * tile_length - length_distance_origins / 2
			)
			
			add_child(casilla)
			
			grid[i].append(casilla)

func _generate_frontline(tile) -> void:
	var area_width : float = map_width
	var area_height : float = 5.0
	var area_length : float = tile.get_node("MeshInstance3D").get_aabb().size.z
	
	var area = Area3D.new()
	var collision_shape = CollisionShape3D.new()
	var box_shape = BoxShape3D.new()
	
	area.collision_layer = 0
	area.collision_mask = 4
	area.body_entered.connect(_on_area_body_entered)
	box_shape.size = Vector3(area_width, area_height, area_length)
	collision_shape.shape = box_shape
	
	area.add_child(collision_shape)
	tile.add_child(area)

func _on_area_body_entered(body: PhysicsBody3D) -> void:
	if body.has_method("next_door"):
		body.next_door()

func _asignar_colores(casilla, fila, columna):
	var mesh = casilla.get_node("MeshInstance3D")
	var material = StandardMaterial3D.new()
	
	if (fila + columna) % 2 == 0:
		material.albedo_color = Color("5fb849")
	else:
		material.albedo_color = Color("6dd154")
		
	mesh.set_surface_override_material(0, material)

func _calculate_map_size(ancho : float, largo : float):
	map_width = ROWS * ancho
	map_length = COLUMNS * largo

func get_tile(fila: int, columna: int):
	if fila < 0 or fila >= ROWS: 
		return null
	if columna < 0 or columna >= COLUMNS: 
		return null
	return grid[fila][columna]

func get_lane_x(fila: int) -> float:
	return grid[fila][0].global_transform.origin.x
