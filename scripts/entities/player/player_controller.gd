extends CharacterBody3D

@export var dungeon: Dungeon = null

func _unhandled_input(event: InputEvent) -> void:


	if event is InputEventKey:

		if event.keycode == KEY_W and event.pressed:
			position.z -= dungeon.GRID_SIZE
		if event.keycode == KEY_S and event.pressed:
			position.z += dungeon.GRID_SIZE
		if event.keycode == KEY_A and event.pressed:
			position.x -= dungeon.GRID_SIZE
		if event.keycode == KEY_D and event.pressed:
			position.x += dungeon.GRID_SIZE

		if event.keycode == KEY_Q and event.pressed:
			rotation.y += 90
		if event.keycode == KEY_E and event.pressed:
			rotation.y -= 90
