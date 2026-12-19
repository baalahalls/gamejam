@tool
extends Node
class_name ProceduralDungeon

const MIN_HORIZONTAL_ROOM_SIZE: int = 5
const MAX_HORIZONTAL_ROOM_SIZE: int = 10
const MIN_VERTICAL_ROOM_SIZE: int = 2
const MAX_VERTICAL_ROOM_SIZE: int = 10

const ROOMS_QUANTITY: int = 10

@onready var dungeon: Dungeon = $Dungeon

var rooms: Dictionary = {}

func _ready() -> void:
	generate_dungeon(ROOMS_QUANTITY)

func generate_dungeon(room_quantity: int):

	var actual_position: Vector2 = Vector2.ZERO

	var directions: Array = [
		Vector2(-1, 0), # left
		Vector2(1, 0), # right
		Vector2(0, -1), #up
		Vector2(0, 1) # down
	]

	var direction: Vector2 = directions[randi_range(0, 3)]

	for room in range(room_quantity):

		if not rooms.has(actual_position):

			var room_horizontal_size: int = randi_range(MIN_HORIZONTAL_ROOM_SIZE, MAX_HORIZONTAL_ROOM_SIZE)
			var room_vertical_size: int = randi_range(MIN_VERTICAL_ROOM_SIZE, MAX_VERTICAL_ROOM_SIZE)

			var room_size: int = room_horizontal_size * room_vertical_size

			rooms[actual_position] = { "size": room_size }

			var mesh_instance: MeshInstance3D = MeshInstance3D.new()
			var plane_mesh: PlaneMesh = PlaneMesh.new()

			plane_mesh.size = Vector2(room_horizontal_size * 2, room_vertical_size * 2)

			mesh_instance.mesh = plane_mesh

			self.add_child(mesh_instance)

			mesh_instance.position = Vector3(actual_position.x * 100, 0, actual_position.y * 100)
			actual_position = actual_position + (direction)

			direction = directions[randi_range(0, 3)]
		else:

			direction = directions[randi_range(0, 3)]
		


		


		

