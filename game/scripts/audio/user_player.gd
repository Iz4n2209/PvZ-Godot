extends AudioStreamPlayer

var _plant_sound = preload("res://sound/effects/ui/planting.mp3")
var _deny_sound = preload("res://sound/effects/ui/buzzer.mp3")
var _sun_pickup = preload("res://sound/effects/ui/sun_pickup.ogg")
var _seed = preload("res://sound/effects/ui/seed_packet_sound.ogg")

func _ready():
	GameManager.connect("ui_effect", self._on_effect)
	volume_db = 0

func funcion(name : String):
	match name:
		"deny":
			stream = _deny_sound
		_:
			stream = null
	play()

func _on_effect(effect_name: String):
	match effect_name:
		"plant":
			stream = _plant_sound
		"deny":
			stream = _deny_sound
		"sun_pickup":
			stream = _sun_pickup
		"seed":
			stream = _seed
		_:
			stream = null
	play()
