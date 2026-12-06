extends Node2D

@onready var lecteur = $lecteur
@onready var metronome = $metronome

func _ready() -> void:
	lecteur.play()



func _on_metronome_beat(actual_beat: int) -> void:
	print("beat", actual_beat)
