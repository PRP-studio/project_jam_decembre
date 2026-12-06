extends Node2D

signal beat

@onready var lecteur = $"../lecteur"

var bpm :int = 140
var beat_duration_ms :int = int(60.0/bpm * 1000)

var last_beat :int = 0
var next_beat_time :int = beat_duration_ms

func _process(delta: float) -> void:
	var actual_time = lecteur.position_ms()
	
	if actual_time >= next_beat_time :
		last_beat += 1
		next_beat_time += beat_duration_ms
		beat.emit()
