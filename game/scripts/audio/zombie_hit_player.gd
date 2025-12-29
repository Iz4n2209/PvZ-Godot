extends AudioStreamPlayer

const HITS = [
	preload("res://sound/effects/entities/zombies/splat.ogg"),
	preload("res://sound/effects/entities/zombies/splat2.ogg"),
	preload("res://sound/effects/entities/zombies/splat3.ogg")
]
	
func hit():
	stream = HITS[randi() % HITS.size()]
	play()
