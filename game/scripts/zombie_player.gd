extends AudioStreamPlayer

@onready var _timer: Timer = $Timer

#region sounds
var EATING = preload("res://sound/effects/entities/zombies/zombie_eating.ogg")
var GULP = preload("res://sound/effects/entities/zombies/zombie_gulp.ogg")

const HITS = [
	preload("res://sound/effects/entities/zombies/splat.ogg"),
	preload("res://sound/effects/entities/zombies/splat2.ogg"),
	preload("res://sound/effects/entities/zombies/splat3.ogg")
]

const GROANS = [
	preload("res://sound/effects/entities/zombies/groan.ogg"),
	preload("res://sound/effects/entities/zombies/groan2.ogg"),
	preload("res://sound/effects/entities/zombies/groan3.ogg"),
	preload("res://sound/effects/entities/zombies/groan4.ogg"),
	preload("res://sound/effects/entities/zombies/groan5.ogg"),
	preload("res://sound/effects/entities/zombies/groan6.ogg")
]
#endregion


func _ready():
	volume_db = 0
	_timer.wait_time = randf_range(12.0, 25.0)
	_timer.start()
	_timer.one_shot = false
	_timer.connect("timeout", Callable(self, "_on_groan_timer_timeout"))

func _on_zombie_effect(name: String) -> void:
	match name:
		"eating":
			stream = EATING
		"eated":
			stream = GULP
		"hit":
			stream = HITS[randi() % HITS.size()]
	play()

func _on_groan_timer_timeout() -> void:
	if !playing:
		var index = randi() % GROANS.size()
		stream = GROANS[index]
		play()
