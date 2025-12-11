extends AudioStreamPlayer

var _zombies_coming = preload("res://sound/effects/game_events/zombies_alarm.ogg")
const NEXT_DOOR = preload("res://sound/effects/game_events/zombies_next_door.ogg")

func _ready():
	GameManager.connect("event_effect", self._on_effect)
	volume_db = 0

func _on_effect(effect_name: String):
	match effect_name:
		"zombies_coming":
			stream = _zombies_coming
		"next_door":
			stream = NEXT_DOOR
	play()
