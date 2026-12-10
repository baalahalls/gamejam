@tool
extends CharacterBody3D

const WALK_ANIMATION_SPEED: float = 0.5
const ROTATION_ANIMATION_SPEED: float = 0.5

const WALK_COOLDOWN = 1
const ROTATION_COOLDOWN = 1.2

@export var dungeon: Dungeon = null

@onready var camera: Camera3D = $Camera

var tween := create_tween()
var is_moving := false
var cooldown = 0


func _process(delta: float) -> void:
	if cooldown > 0:
		cooldown -= 2 * delta

func _unhandled_input(event: InputEvent) -> void:

	player_movement(event)


func player_movement(event: InputEvent) -> void:

	if event is InputEventKey:

		if event.keycode == KEY_W and event.pressed and cooldown <= 0:
			reset_tween()
			tween.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
			tween.tween_property(
			self, "global_position", position - camera.transform.basis.z * dungeon.GRID_SIZE, WALK_ANIMATION_SPEED)
			is_moving = true
			cooldown += WALK_COOLDOWN
		elif event.keycode == KEY_S and event.pressed and cooldown <= 0:
			reset_tween()
			tween.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
			tween.tween_property(
			self, "global_position", position + camera.transform.basis.z * dungeon.GRID_SIZE, WALK_ANIMATION_SPEED)
			is_moving = true
			cooldown += WALK_COOLDOWN
		elif event.keycode == KEY_A and event.pressed and cooldown <= 0:
			reset_tween()
			tween.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
			tween.tween_property(
			self, "global_position", position - camera.transform.basis.x * dungeon.GRID_SIZE, WALK_ANIMATION_SPEED)
			is_moving = true
			cooldown += WALK_COOLDOWN
		elif event.keycode == KEY_D and event.pressed and cooldown <= 0:
			reset_tween()
			tween.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
			tween.tween_property(
			self, "global_position", position + camera.transform.basis.x * dungeon.GRID_SIZE, WALK_ANIMATION_SPEED)
			is_moving = true
			cooldown += WALK_COOLDOWN

		if event.keycode == KEY_Q and event.pressed and cooldown <= 0:
			reset_tween()
			tween.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
			tween.tween_property(camera, "global_rotation", camera.global_rotation + Vector3(0, deg_to_rad(90), 0), ROTATION_ANIMATION_SPEED)
			cooldown += ROTATION_COOLDOWN
		elif event.keycode == KEY_E and event.pressed and cooldown <= 0:
			reset_tween()
			tween.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)
			tween.tween_property(camera, "global_rotation", camera.global_rotation - Vector3(0, deg_to_rad(90), 0), ROTATION_ANIMATION_SPEED)
			cooldown += ROTATION_COOLDOWN


func reset_tween() -> void:
	if tween:
		tween.kill()
		tween = create_tween()
