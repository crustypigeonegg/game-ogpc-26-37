extends Node2D

@onready var mesh: MeshInstance2D = $MeshInstance2D

@onready var collision: CollisionShape2D = $CollisionShape2D


func _ready() -> void:
	mesh.visible = false
	collision.disabled = true


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.name =="character":
		mesh.visible = true
		collision.disabled = false
