extends Node3D

const ROWS : int = 5
const COLUMNS : int = 9

var grid = []
var map_width : float = 0.0
var map_length : float = 0.0
@onready var _tile_scene = preload("res://scenes/map/tile.tscn")

signal map_ready(map_width : float, map_long : float, center : Vector3)

func _ready() -> void:
	_generate_map()
	_generate_frontline(get_tile(ROWS/2, 6))
	emit_signal("map_ready", map_width, map_length, global_transform.origin)

func _generate_map():
	grid.clear()
	
	var mesh = _tile_scene.instantiate().get_node("MeshInstance3D")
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
			var tile = _tile_scene.instantiate()
			
			tile.fila = i
			tile.columna = j
			
			_assign_colors(tile, i, j)
			
			tile.global_transform.origin = Vector3(
				i * tile_width - width_distance_origins / 2,
				0,
				j * tile_length - length_distance_origins / 2
			)
			
			add_child(tile)
			
			grid[i].append(tile)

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

func _assign_colors(casilla, row, col):
	var mesh = casilla.get_node("MeshInstance3D")
	var material = StandardMaterial3D.new()
	
	if (row + col) % 2 == 0:
		material.albedo_color = Color("5fb849")
	else:
		material.albedo_color = Color("6dd154")
		
	mesh.set_surface_override_material(0, material)

func _calculate_map_size(width : float, length : float):
	map_width = ROWS * width
	map_length = COLUMNS * length

func get_tile(row: int, col: int):
	if row < 0 or row >= ROWS: 
		return null
	if col < 0 or col >= COLUMNS: 
		return null
	return grid[row][col]

func get_lane_x(fila: int) -> float:
	return grid[fila][0].global_transform.origin.x
