extends Panel

@onready var _texture : TextureButton = $TextureButton
@onready var _label : Label = $Label
@onready var _timer : Timer = $Timer
@onready var _cooldown_bar : ProgressBar = $ProgressBar
@export var _texture_normal : Texture2D
@export var _texture_pressed : Texture2D
@export var _texture_hover : Texture2D
@export var _texture_disabled : Texture2D
@export var _texture_focused : Texture2D

@export var cooldown : float = 0.0
@export var cost : int = 0
@export var _plant : PackedScene

func _process(delta: float) -> void:
	if GameManager.sun < cost || !_timer.is_stopped():
		_texture.texture_normal = _texture_disabled 
	else:
		_texture.texture_normal = _texture_normal
		
	if _timer.time_left > 0:
		_cooldown_bar.value = (_timer.time_left / _timer.wait_time) * _cooldown_bar.max_value

func _ready() -> void:
	GameManager.connect("clicked", self._deselect)
	GameManager.connect("planted", self._start_timer)
	_texture.texture_normal = _texture_normal
	_texture.texture_pressed = _texture_pressed
	_texture.texture_hover = _texture_hover
	_texture.texture_disabled = _texture_disabled
	_texture.texture_focused  = _texture_focused 
	_texture.pressed.connect(_on_button_pressed)
	
	_label.text = str(cost)
	
	_timer.one_shot = true
	_timer.wait_time = cooldown
	
	_cooldown_bar.value = 0
	_cooldown_bar.mouse_filter = Control.MOUSE_FILTER_IGNORE


func _start_timer(plant : PackedScene) -> void:
	if plant == _plant:
		_timer.start()
		_cooldown_bar.value = 100

func _deselect() -> void:
		_texture.release_focus()

func _on_button_pressed() -> void:
		GameManager.seleccionar_planta(cost, _plant, !_timer.is_stopped())

# para cambiar la textura a <<normal>> si el jugador pulsó el paquete mientras recargaba
func _on_timer_timeout() -> void:
	_texture.release_focus()

func _on_texture_button_focus_entered() -> void:
	if _texture.texture_normal != _texture_disabled:
		_cooldown_bar.value = 100

func _on_texture_button_focus_exited() -> void:
	_cooldown_bar.value = 0
