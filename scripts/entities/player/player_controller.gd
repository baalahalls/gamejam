extends CharacterBody3D

const WALK_ANIMATION_DURATION: float = 0.3
const ROTATION_ANIMATION_DURATION: float = 0.3

@export var dungeon: Dungeon = null

@onready var camera: Camera3D = $Camera

#CHLOE: This is the player's current value for their position on the grid.
var grid_position: Vector2i = Vector2i.ZERO

#CHLOE: Creating the tween before implementing an animation function for it could lead to undesirable behavior. 
#CHLOE: Therefore, simply initializing the variable resolves this issue.
var tween: Tween

#TO DO: REMOVE THIS COMMENT IN THE NEXT COMMIT PLS
#CHLOE: I removed the `is_moving` variable; with the new integration of `Tween.is_running()`, it has become redundant in the code.

#TO DO: REMOVE THIS COMMENT IN THE NEXT COMMIT PLS
#CHLOE: I removed the cooldown system; it was unnecessary and very buggy :p. 
#CHLOE: If we were to increase the WALK_ANIMATION_DURATION, the tween would cut the animation off before it finished.

func _unhandled_input(event: InputEvent) -> void:

	player_movement(event)

func player_movement(event: InputEvent) -> void:

	#CHLOE: I discovered this function in Tween called is_running(). 
	#CHLOE: It can check whether the tween is currently running, so it serves the same purpose as a cooldown 
	#CHLOE: but if you change the WALK_ANIMATION_DURATION variable, the game won't break.

	#CHLOE: Here, we check whether the tween is null; if it is, we create the animatio
	#CHLOE: which assigns a value to the variable and prevents any undesirable behavior that could break the game. 
	#CHLOE: Alternatively, we check to ensure there isn't already an animation running (I explain this above).

	#CHLOE: I switched from `event.key` to `event.action` so that, in the future, 
	#CHLOE: we can implement other types of controllers, such as gamepads, touchpads, and so on.

	#CHLOE: I applied a lot of DRY (Don't Repeat Yourself) principles—something I learned from a Godot video. 
	#CHLOE: I refactored our movement logic to be less repetitive; 
	#CHLOE: it now uses a function that takes the desired movement direction as an argument. 
	#CHLOE: Specifically, we pass in the camera's directional vectors—for example, `-camera.transform.basis.z` represents the direction the camera is facing.
	if tween == null or not tween.is_running():

		if event.is_action_pressed("movement_forward"):

			
			move_in_direction(-camera.global_transform.basis.z)

		elif event.is_action_pressed("movement_back"):

			move_in_direction(camera.global_transform.basis.z)

		elif event.is_action_pressed("movement_left"):

			move_in_direction(-camera.global_transform.basis.x)

		elif event.is_action_pressed("movement_right"):

			move_in_direction(camera.global_transform.basis.x)

		elif event.is_action_pressed("movement_rotation_left"):

			rotate_in_angle(90)

		elif event.is_action_pressed("movement_rotation_right"):

			rotate_in_angle(-90)

			

func move_in_direction(direction: Vector3) -> void:

	#CHLOE: Here, I am converting the direction Vector3 into a Vector2i and adding it to the player's current position.
	var target_cell: Vector2i = grid_position + Vector2i(roundi(direction.x), roundi(direction.z))

	prepare_tween()
	tween.tween_property(self, "global_position", dungeon.grid_to_world(target_cell), WALK_ANIMATION_DURATION)

	#CHLOE: Here, I connect the tween's completion signal to the `_on_movement_finished()` function
	#CHLOE: so that we can check whether the animation has finished and then update the player's position.
	tween.finished.connect(_on_movement_finished.bind(target_cell))

func rotate_in_angle(angle: float) -> void:

	prepare_tween()
	tween.tween_property(camera, "global_rotation", camera.global_rotation + Vector3(0, deg_to_rad(angle), 0), ROTATION_ANIMATION_DURATION)


#CHLOE: Since our animation only begins after another one finishes, calling `Tween.kill()` 
#CHLOE: was unnecessary—when a `Tween` completes its animation, both `is_running` and `is_valid` are set to `false`. 
#CHLOE I’ve removed that call and renamed the functionn to something more appropriate.
func prepare_tween() -> void:

	tween = create_tween()
	tween.set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_IN_OUT)


#CHLOE: This function signals that the player's movement has ended. We then apply the new position to the player.
func _on_movement_finished(target_cell: Vector2i) -> void:
	grid_position = target_cell
