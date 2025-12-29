extends Panel

@onready var _sun : int = GameManager.sun
@onready var label = $Label

func _ready() -> void:
	GameManager.connect("descontar_soles", self._on_descuento)
	label.text = str(_sun)

func _on_descuento(amount : int) -> void:
	label.text = str(amount)
