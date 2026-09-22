extends AudioStreamPlayer

const LEVEL_MUSIC = preload("res://global/kundo_nova_001.ogg")


func _play_music(music: AudioStream, volume = 0.0 ):
	
	stream = music
	volume_db = volume
	play()
	
	
func _play_level_music():
	_play_music(LEVEL_MUSIC)
