extends Node2D

@onready var tile_map: TileMap = $TileMap
@onready var collision: CollisionShape2D = $CollisionShape2D


func _ready() -> void:
	tile_map.visible = false
	collision.disabled = true


func _on_area_2d_body_entered(body: Node2D) -> void:
	tile_map.visible = true
	collision.disabled = false
