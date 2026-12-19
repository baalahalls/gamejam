extends Node3D
class_name Dungeon

const GRID_SIZE: int = 2;

#CHLOE: This function will be useful for any systems that need to convert grid positions into 3D physical positions in the world.
func grid_to_world(grid_coords: Vector2i) -> Vector3:

    return Vector3(grid_coords.x * GRID_SIZE, 0, grid_coords.y * GRID_SIZE)
