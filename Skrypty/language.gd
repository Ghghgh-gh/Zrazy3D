extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _on_button_button_down() -> void:
	get_tree().change_scene_to_file("res://Sceny/menu.tscn")


func _on_polski_button_down() -> void:
	TranslationServer.set_locale("pl")

func _on_ang_button_down() -> void:
	TranslationServer.set_locale("en")
	
func _on_filippino_button_down() -> void:
	TranslationServer.set_locale("fil")
