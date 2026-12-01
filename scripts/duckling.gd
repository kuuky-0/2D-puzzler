class_name Duckling
extends Node2D
@export var attachable := true
@export var ugly := false
@export var sprite: AnimatedSprite2D
var sprite_node_pos_tween: Tween

const tile_size: Vector2 = Vector2(32, 32)
var cell := Vector2i.ZERO 

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	cell = Vector2i((global_position / tile_size).floor())
	print("duckling", cell)
	
func apply_move(dir: Vector2i) -> void:
	cell += dir
	global_position += Vector2(dir) * tile_size
	sprite.global_position = global_position - Vector2(dir) * tile_size
	
	if sprite_node_pos_tween:
		sprite_node_pos_tween.kill()
	sprite_node_pos_tween = create_tween()
	sprite_node_pos_tween.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	sprite_node_pos_tween.tween_property(sprite, "position", Vector2.ZERO, 0.185).set_trans(Tween.TRANS_SINE)
