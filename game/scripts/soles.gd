extends Panel

@onready var _sun : int = GameManager.sun
@onready var label = $Label

func _ready() -> void:
	GameManager.connect("not_enough_sun", self._turn_red)
	GameManager.connect("descontar_soles", self._on_descuento)
	label.text = str(_sun)

func _turn_red():
	label.add_theme_color_override("font_color", Color(1, 0, 0))

func _on_descuento(amount : int) -> void:
	label.text = str(amount)
