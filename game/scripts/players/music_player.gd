extends AudioStreamPlayer


var MUSIC = [
	preload("res://sound/music/22.-Moongrains.ogg"),
	preload("res://sound/music/24.-Watery-Graves.ogg"),
	preload("res://sound/music/03.-Grasswalk_Low.ogg")
]

func random() -> int:
	return randi() % 2 + 1
	
func _ready():
	var index = randi() % MUSIC.size()
	stream = MUSIC[index]
	volume_db = -5
	play()
