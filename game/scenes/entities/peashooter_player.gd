extends AudioStreamPlayer


var THROWS = [
	preload("res://sound/effects/entities/peashooter/throw.ogg"),
	preload("res://sound/effects/entities/peashooter/throw2.ogg"),
]

func _ready() -> void:
	get_parent().connect("attack", self._play)


func _play() -> void:
	var random = randi() % THROWS.size()
	stream = THROWS[random]
	play()
