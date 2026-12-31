extends Node

func _ready():
	var ts: TileSet = get_node("solid").tile_set
	var td := (ts.get_source(0) as TileSetAtlasSource).get_tile_data(Vector2i(0, 0), 0)
	td.add_collision_polygon(0)
	td.set_collision_polygon_points(0, 0, PackedVector2Array([
		Vector2(-12, -12), Vector2(12, -12), Vector2(12, 12), Vector2(-12, 12)
]))
