extends CharacterBody3D

enum {WALK, ATTACK, DIE}

var _speed : float = 55.0
const _DIRECTION : int = 1

@export var _shader_proximity : ShaderMaterial
@onready var _timer: Timer = $Timer
@onready var _animation: AnimationPlayer = $Sketchfab_Scene/AnimationPlayer
@onready var _plant : BasePlant = null 
var girl_next_door = false
var _strongness : int = 100
var _attack_cooldown : float = 1.0
var _current_state = WALK
var _previous_state = null
var _health : int = 100
signal effect(name : String)

func _ready() -> void:
	add_to_group("zombies")
	_timer.connect("timeout", _attack_plant)
	_timer.wait_time = _attack_cooldown
	rotation.y = deg_to_rad(-150)
	rotation.x = deg_to_rad(20)
	rotation.z = deg_to_rad(-20)

func _apply_shader_to_meshes(node: Node, shader : ShaderMaterial) -> void:
	for child in node.get_children():
		if child is MeshInstance3D:
			var mat := shader.duplicate()
			child.material_overlay = mat
		_apply_shader_to_meshes(child, shader)

func next_door() -> void:
	_apply_shader_to_meshes(self, _shader_proximity)
	GameManager.emit_signal("event_effect", "next_door")

func _process(delta: float) -> void:
	if _health <= 0:
		queue_free()

func _attack_plant() -> void:
	if _plant != null:
		_plant.take_damage(_strongness)
		emit_signal("effect", "eating")
		_timer.start()

func _on_hitbox_area_entered(area: Area3D) -> void:
	_health -= area.damage
	emit_signal("effect", "hit")
