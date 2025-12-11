extends Sprite2D

@export var borrar_shader: Shader

@export var flash_on_time: float = 0.15
@export var flash_off_time: float = 0.5

var _timer := 0.0
var _is_flashing := false

var _mat: ShaderMaterial

func _ready() -> void:
	_mat = ShaderMaterial.new()
	_mat.shader = borrar_shader
	material = _mat
	set_process(true)

func _process(delta: float) -> void:
	_timer += delta

	if _is_flashing:
		if _timer >= flash_on_time:
			_disable()
	else:
		if _timer >= flash_off_time:
			_enable()

func _enable():
	_is_flashing = true
	_timer = 0.0

	if _mat:
		# Debe existir este parámetro en el shader
		_mat.set_shader_parameter("flash_amount", 1.0)

func _disable():
	_is_flashing = false
	_timer = 0.0

	if _mat:
		_mat.set_shader_parameter("flash_amount", 0.0)
