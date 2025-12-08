extends Node3D


var wynik : int = 0
@export var tablica_wynikow : Label
@onready var pop_sound: AudioStreamPlayer = $PopSound


func _aktualizacja_wyniku(wartosc_punktowa) -> void:
	wynik += wartosc_punktowa
	tablica_wynikow.text = str("WYNIK: ", wynik)
	pop_sound.play()
