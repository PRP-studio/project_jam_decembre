extends Node2D

@onready var lecteur = $lecteur

func _ready() -> void:
	lecteur.play()

func _on_metronome_beat() -> void:
	print("beat")
	return
