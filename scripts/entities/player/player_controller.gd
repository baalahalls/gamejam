extends CharacterBody3D

@export var dungeon: Dungeon = null

func _unhandled_input(event: InputEvent) -> void:

	if event is InputEventKey:

		if event.keycode == KEY_W and event.pressed:
			
			position += Vector3(position.x, position.y, position.z - dungeon.GRID_SIZE)
