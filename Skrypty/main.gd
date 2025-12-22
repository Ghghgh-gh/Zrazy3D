extends Node3D

@export var tablica_wynikow : Label

var wynik : int = 0
var startowe_balony = []

@onready var pop_sound: AudioStreamPlayer = $PopSound
@onready var kontener_balonow: Node = $KontenerBalonow

func _ready() -> void:
	#print(startowe_balony[0])
	for baloon in kontener_balonow.get_children():
		startowe_balony.append({
			"transform": baloon.transform
		})

func _aktualizacja_wyniku(wartosc_punktowa) -> void:
	wynik += wartosc_punktowa
	tablica_wynikow.text = str("WYNIK: ", wynik)
	pop_sound.play()
	
	await get_tree().create_timer(0.1).timeout
	if kontener_balonow.get_child_count() == 0:
		print("powinienem zresetowac")
		_respawn_baloons()
	
func _respawn_baloons():
	var baloon_scene = load("res://Sceny/baloon.tscn")
	for data in startowe_balony:
		var baloon = baloon_scene.instantiate()
		baloon.transform = data.transform
		kontener_balonow.add_child(baloon)
		





func _on_button_button_down() -> void:
	get_tree().change_scene_to_file("res://Sceny/menu.tscn")
