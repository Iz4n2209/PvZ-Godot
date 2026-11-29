extends Node

# Every sound is loaded at runtime and only if the file exists, so deleting
# an audio file never breaks the game: that sound is simply skipped.
# To add your own audio, drop the file in res://sound/ and add its path below.

const USER_SOUNDS := {
	"plant": "res://sound/effects/ui/planting.mp3",
	"deny": "res://sound/effects/ui/buzzer.mp3",
	"sun_pickup": "res://sound/effects/ui/sun_pickup.ogg",
	"seed": "res://sound/effects/ui/seed_packet_sound.ogg",
}

const ALARM_SOUNDS := {
	"zombies_coming": "res://sound/effects/game_events/zombies_alarm.ogg",
	"next_door": "res://sound/effects/game_events/zombies_next_door.ogg",
}

const MUSIC_TRACKS : Array[String] = [
	# "res://sound/music/your_track.ogg",
]

var user_player: AudioStreamPlayer
var alarm_player: AudioStreamPlayer
var music_player: AudioStreamPlayer

var _cache := {}

func _ready():
	user_player = AudioStreamPlayer.new()
	music_player = AudioStreamPlayer.new()
	alarm_player = AudioStreamPlayer.new()

	add_child(user_player)
	add_child(music_player)
	add_child(alarm_player)

	music_play()

# Returns the audio stream for a path, or null if the file does not exist.
func _load_stream(path: String) -> AudioStream:
	if _cache.has(path):
		return _cache[path]
	var stream : AudioStream = null
	if ResourceLoader.exists(path):
		stream = load(path) as AudioStream
	_cache[path] = stream
	return stream

func _play(player: AudioStreamPlayer, path: String) -> void:
	var stream := _load_stream(path)
	if stream == null:
		return
	player.stream = stream
	player.play()

#region user
func user_play(name: String) -> void:
	if USER_SOUNDS.has(name):
		_play(user_player, USER_SOUNDS[name])
#endregion

#region alarm
func alarm_play(name: String) -> void:
	if ALARM_SOUNDS.has(name):
		_play(alarm_player, ALARM_SOUNDS[name])
#endregion

#region music
func music_play() -> void:
	if MUSIC_TRACKS.is_empty():
		return
	music_player.volume_db = -5
	_play(music_player, MUSIC_TRACKS[randi() % MUSIC_TRACKS.size()])
#endregion
