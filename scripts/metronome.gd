extends Node2D

signal beat(actual_beat: int)
signal enter_beat_window(beat: int)
signal exit_beat_window(beat: int)

@onready var lecteur = $"../lecteur"

var bpm :int = 140
var beat_duration_ms :int = int(60.0/bpm * 1000)

var last_beat :int = 0
var next_beat_time :int = beat_duration_ms

var active_beat :int = -1
var margin_ms :int = 80

var active_beat_start_position :int = next_beat_time - margin_ms
var active_beat_end_position :int = next_beat_time + margin_ms

func _process(delta: float) -> void:
	var actual_time = lecteur.position_ms()
	
	if actual_time >= next_beat_time :
		last_beat += 1
		next_beat_time += beat_duration_ms
		beat.emit(last_beat)
	
	if actual_time >= active_beat_start_position :
		active_beat = last_beat + 1
		active_beat_start_position += beat_duration_ms
		enter_beat_window.emit(active_beat)
	
	if actual_time >= active_beat_end_position :
		active_beat_end_position += beat_duration_ms
		exit_beat_window.emit(active_beat)
		active_beat = -1
