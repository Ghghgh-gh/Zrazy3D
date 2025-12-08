extends Area3D

@export var punkty : int = 1
@export var przysrot_balona : float = 0.2
@export var max_klikow : int = 3

func _on_input_event(camera: Node, event: InputEvent,
event_position: Vector3, normal: Vector3, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		scale += Vector3.ONE * przysrot_balona
		
		max_klikow -= 1
		
		if max_klikow == 0:
			get_node("/root/Main")._aktualizacja_wyniku(punkty)
			queue_free()
