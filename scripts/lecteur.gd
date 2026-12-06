extends AudioStreamPlayer


func position_ms() -> int:
	return int(get_playback_position() * 1000)
