extends Camera2D

@export var target: PlayerMamaDuck # Assign your Player node
@export var map: TileMap    # Assign your Map (TileMap or TileMapLayer)

func _ready() -> void:
	if map == null:
		return

	var used_rect: Rect2i = map.get_used_rect()
	var tile_size: Vector2 = Vector2(map.tile_set.tile_size) * map.scale

	var top_left: Vector2 = map.global_position + Vector2(used_rect.position) * tile_size
	var bottom_right: Vector2 = top_left + Vector2(used_rect.size) * tile_size

	limit_left = int(top_left.x)
	limit_top = int(top_left.y)
	limit_right = int(bottom_right.x)
	limit_bottom = int(bottom_right.y)

func _process(_delta: float) -> void:
	if target != null:
		global_position = target.global_position
