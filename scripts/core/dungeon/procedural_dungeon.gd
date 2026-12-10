@tool
extends Node
class_name ProceduralDungeon

enum BLOCKS_TYPE {
	NOTHING,
	FLOOR
}

const MAX_ROOMS_SIZE: int = 5
const MIN_ROOMS_SIZE: int = 3

const DUNGEONS_ROOMS_QUANTITY: int = 5;

var rooms: Dictionary = {}

@onready var dungeon: Dungeon = $Dungeon

func _ready() -> void:
	generate_dungeon(DUNGEONS_ROOMS_QUANTITY)
	build_dungeon_visual()

func generate_dungeon(rooms_quantity: int) -> void:

	var actual_position: Vector2 = Vector2.ZERO

	var directions = [
		Vector2(-2, 0), # left
		Vector2(2, 0), # right
		Vector2(0, -2), # up
		Vector2(0, 2) # down
	]

	for room in range(rooms_quantity):

		var direction = directions[randi_range(0, 3)]

		var room_size: int = randi_range(MIN_ROOMS_SIZE, MAX_ROOMS_SIZE)
		var room_blocks: Dictionary = generate_room_blocks(room_size)

		rooms[actual_position] = { "size": room_size, "blocks": room_blocks}

		actual_position = (actual_position) + direction

func generate_room_blocks(size: int) -> Dictionary:

	var blocks: Dictionary = {}

	for y in range(-size, size):

		for x in range(-size, size):

			var pool: float = randf()

			var block_coords: Vector2i = Vector2i(x, y)

			if pool < 0.8:

				blocks[block_coords] = { "type": BLOCKS_TYPE.FLOOR }
			elif pool > 0.8:

				blocks[block_coords] = { "type": BLOCKS_TYPE.NOTHING }

	return blocks

func build_dungeon_visual() -> void:

	for room_coords in rooms.keys():

		var position: Vector2i = room_coords

		var node_instance: Node3D = Node3D.new()

		node_instance.position = Vector3(position.x, 0, position.y)

		for block_coords in rooms[room_coords].blocks.keys():

			var block = rooms[room_coords].blocks[block_coords]

			match block.type:

				BLOCKS_TYPE.FLOOR:

					var mesh_instance: MeshInstance3D = MeshInstance3D.new()
					var plane_mesh: PlaneMesh = PlaneMesh.new()

					plane_mesh.size = Vector2(dungeon.GRID_SIZE, dungeon.GRID_SIZE)

					mesh_instance.mesh = plane_mesh

					mesh_instance.position = Vector3(block_coords.x, 0 ,block_coords.y)
					node_instance.add_child(mesh_instance)

				BLOCKS_TYPE.NOTHING:

					continue
		
		self.add_child(node_instance)
