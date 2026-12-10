@tool
extends CharacterBody3D

@export var dungeon: Dungeon = null

@onready var camera: Camera3D = $Camera

func _unhandled_input(event: InputEvent) -> void:


	if event is InputEventKey:


		if event.keycode == KEY_W and event.pressed:
			position -= camera.transform.basis.z * dungeon.GRID_SIZE
		if event.keycode == KEY_S and event.pressed:
			position += camera.transform.basis.z * dungeon.GRID_SIZE
		if event.keycode == KEY_A and event.pressed:
			position -= camera.transform.basis.x * dungeon.GRID_SIZE
		if event.keycode == KEY_D and event.pressed:
			position += camera.transform.basis.x * dungeon.GRID_SIZE

		if event.keycode == KEY_Q and event.pressed:
			camera.rotate_y(deg_to_rad(90))
		if event.keycode == KEY_E and event.pressed:
			camera.rotate_y(deg_to_rad(-90))
