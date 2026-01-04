extends CharacterBody3D
class_name Zombie

#region atributes
#region references
@export var _shader_proximity : ShaderMaterial
@onready var _timer: Timer = $Timer
@onready var animation: AnimationPlayer = $Sketchfab_Scene/AnimationPlayer
@onready var plant : BasePlant = null 
@onready var zombie_attack_player: AudioStreamPlayer = $ZombieAttackPlayer
@onready var zombie_hit_player: AudioStreamPlayer = $ZombieHitPlayer
#endregion

#region movement
var _speed : float = 55.0
const DIRECTION : int = 1
#endregion

#region control
var _strongness : int = 100
var _attack_cooldown : float = 1.0
var _health : int = 100
#endregion
#endregion

#region methods
#region core functions
func _ready() -> void:
	add_to_group("zombies")
	_timer.connect("timeout", _attack_plant)
	_timer.wait_time = _attack_cooldown
	rotation.y = deg_to_rad(-150)
	rotation.x = deg_to_rad(20)
	rotation.z = deg_to_rad(-20)

func next_door() -> void:
	_apply_shader_to_meshes(self, _shader_proximity)
	AudioManager.alarm_play("next_door")

func _attack_plant() -> void:
	if plant != null:
		var killed : bool  = plant.take_damage(_strongness)
		zombie_attack_player.attack_play("eating")
		
		if killed:
			zombie_attack_player.attack_play("eated")
			plant = null
		_timer.start()

func _on_hitbox_area_entered(area: Area3D) -> void:
	_health -= area.damage
	zombie_hit_player.hit()
	if _health <= 0:
		queue_free()
#endregion

#region auxiliary functions
func _apply_shader_to_meshes(node: Node, shader: ShaderMaterial) -> void:
	for child in node.get_children():
		if child is MeshInstance3D:
			child.material_overlay = shader
		_apply_shader_to_meshes(child, shader)
#endregion

func _on_visible_on_screen_notifier_3d_screen_exited() -> void:
	queue_free()
#endregion
