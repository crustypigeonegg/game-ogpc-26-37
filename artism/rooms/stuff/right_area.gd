extends Area2D







func _on_body_entered(body: Node2D) -> void:
	if body.name == "character":
		Global.right_area = true
