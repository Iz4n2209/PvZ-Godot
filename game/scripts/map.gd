extends Node3D

const ROWS : int = 5
const COLUMNS : int = 9

@onready var _casilla_scene = preload("res://scenes/map/tile.tscn")

var grid = []

var ancho_mapa : float = 0.0
var largo_mapa : float = 0.0

signal map_ready(map_width : float, map_long : float, center : Vector3)

func _ready() -> void:
	_crear_mapa()
	emit_signal("map_ready", ancho_mapa, largo_mapa, global_transform.origin)


func _calcular_tamaño(ancho : float, largo : float):
	ancho_mapa = ROWS * ancho
	largo_mapa = COLUMNS * largo


func _asignar_colores(casilla, fila, columna):
	var mesh = casilla.get_node("MeshInstance3D")
	var material = StandardMaterial3D.new()
	
	if (fila + columna) % 2 == 0:
		material.albedo_color = Color("5fb849")
	else:
		material.albedo_color = Color("6dd154")
		
	mesh.set_surface_override_material(0, material)


func _generate_frontline(tile) -> void:
	var area_width : float = ancho_mapa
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


func _crear_mapa():
	grid.clear()
	
	var mesh = _casilla_scene.instantiate().get_node("MeshInstance3D")
	var aabb = mesh.mesh.get_aabb()
	var ancho = aabb.size.x
	var largo = aabb.size.z
	mesh.queue_free()
	
	_calcular_tamaño(ancho, largo)
	
	var total_ancho = (ROWS - 1) * ancho
	var total_largo = (COLUMNS - 1) * largo
	
	for i in range(ROWS):
		grid.append([])
		
		for j in range(COLUMNS):
			var casilla = _casilla_scene.instantiate()
			
			casilla.fila = i
			casilla.columna = j
			
			_asignar_colores(casilla, i, j)
			
			casilla.global_transform.origin = Vector3(
				i * ancho - total_ancho / 2,
				0,
				j * largo - total_largo / 2
			)
			
			add_child(casilla)
			
			grid[i].append(casilla)
	
	
	_generate_frontline(get_tile(ROWS/2, 6))


func get_tile(fila: int, columna: int):
	if fila < 0 or fila >= ROWS: 
		return null
	if columna < 0 or columna >= COLUMNS: 
		return null
	return grid[fila][columna]



func get_lane_x(fila: int) -> float:
	return grid[fila][0].global_transform.origin.x
