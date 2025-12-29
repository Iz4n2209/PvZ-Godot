extends Node

#region user
var user_player: AudioStreamPlayer
var _plant_sound = preload("res://sound/effects/ui/planting.mp3")
var _deny_sound = preload("res://sound/effects/ui/buzzer.mp3")
var _sun_pickup = preload("res://sound/effects/ui/sun_pickup.ogg")
var _seed = preload("res://sound/effects/ui/seed_packet_sound.ogg")

func user_play(name: String):
	match name:
		"plant":
			user_player.stream = _plant_sound
		"deny":
			user_player.stream = _deny_sound
		"sun_pickup":
			user_player.stream = _sun_pickup
		"seed":
			user_player.stream = _seed
		_:
			user_player.stream = null
	user_player.play()
#endregion

#region alarm
var alarm_player: AudioStreamPlayer
var ZOMBIES_COMING = preload("res://sound/effects/game_events/zombies_alarm.ogg")
const NEXT_DOOR = preload("res://sound/effects/game_events/zombies_next_door.ogg")

func alarm_play(name : String):
	match name:
		"zombies_coming":
			alarm_player.stream = ZOMBIES_COMING
		"next_door":
			alarm_player.stream = NEXT_DOOR
		_:
			alarm_player.stream = null
	alarm_player.play()
#endregion

#region music
var music_player: AudioStreamPlayer
var MUSIC = [
	preload("res://sound/music/22.-Moongrains.ogg"),
	preload("res://sound/music/24.-Watery-Graves.ogg"),
	preload("res://sound/music/03.-Grasswalk_Low.ogg")
]

func music_play():
	var index = randi() % MUSIC.size()
	music_player.stream = MUSIC[index]
	music_player.volume_db = -5
	music_player.play()
#endregion

func _ready():
	user_player = AudioStreamPlayer.new()
	music_player = AudioStreamPlayer.new()
	alarm_player = AudioStreamPlayer.new()
	
	add_child(user_player)
	add_child(music_player)
	add_child(alarm_player)
	
	music_play()
