extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Sceny/main.tscn")


func _on_ustawienia_button_down() -> void:
	get_tree().change_scene_to_file("res://Sceny/language.tscn")


func _on_wyjscie_button_down() -> void:
	get_tree().quit()
