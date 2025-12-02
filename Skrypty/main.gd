extends Node3D


var wynik : int = 0
@export var tablica_wynikow : Label

func _aktualizacja_wyniku(wartosc_punktowa) -> void:
	wynik += wartosc_punktowa
	tablica_wynikow.text = str("WYNIK: ", wynik)
