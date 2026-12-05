extends Node



func _ready() -> void:
	var room_num: int = 1
	var current_room = "res://rooms/room" + str(room_num) + ".tscn"
	var current_scene = load(current_room)
	var running_out_of_var_names = current_scene.instantiate()
	add_child(running_out_of_var_names)
	
