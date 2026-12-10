@tool
extends CharacterBody3D

@export var dungeon: Dungeon = null

@onready var camera: Camera3D = $Camera

var tween := create_tween()
var is_moving := false

func _unhandled_input(event: InputEvent) -> void:

	player_movement(event)


func player_movement(event: InputEvent) -> void:

	if event is InputEventKey:

		if event.keycode == KEY_W and event.pressed:
			reset_tween()
			tween.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
			tween.tween_property(
			self, "global_position", position - camera.transform.basis.z * dungeon.GRID_SIZE, 0.7)
		elif event.keycode == KEY_S and event.pressed:
			reset_tween()
			tween.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
			tween.tween_property(
			self, "global_position", position + camera.transform.basis.z * dungeon.GRID_SIZE, 0.7)
		elif event.keycode == KEY_A and event.pressed:
			reset_tween()
			tween.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
			tween.tween_property(
			self, "global_position", position - camera.transform.basis.x * dungeon.GRID_SIZE, 0.7)
		elif event.keycode == KEY_D and event.pressed:
			reset_tween()
			tween.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
			tween.tween_property(
			self, "global_position", position + camera.transform.basis.x * dungeon.GRID_SIZE, 0.7)

		if event.keycode == KEY_Q and event.pressed:
			camera.rotate_y(deg_to_rad(90))
		if event.keycode == KEY_E and event.pressed:
			camera.rotate_y(deg_to_rad(-90))



func reset_tween() -> void:
	if tween:
		tween.kill()
		tween = create_tween()
