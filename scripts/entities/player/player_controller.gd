extends CharacterBody3D

func _unhandled_input(event: InputEvent) -> void:

    if event is InputEventKey:

        if event.keycode == KEY_W and event.pressed: