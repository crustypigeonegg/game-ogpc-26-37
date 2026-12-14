extends Node


@onready var character: CharacterBody2D = $"../character"
@onready var room_num: int
@onready var current_room
@onready var current_scene
@onready var room_instance
func _ready() -> void:
	room_num = 1
	current_room = "res://rooms/room" + str(room_num) + ".tscn"
	current_scene = load(current_room)
	room_instance = current_scene.instantiate()
	add_child(room_instance)



func _process(_delta: float) -> void:
	if Global.right_area:
		Global.right_area = false
		get_child(0).queue_free()
		room_num +=1
		current_room = "res://rooms/room" + str(room_num) + ".tscn"
		current_scene = load(current_room)
		room_instance = current_scene.instantiate()
		add_child(room_instance)
		var Larea := room_instance.get_node("left_area") as Node2D
		character.global_position = Larea.global_position
		#await get_tree().create_timer(0.5).timeout
		
	if Global.left_area:
		Global.left_area = false
		get_child(0).queue_free()
		room_num -=1
		current_room = "res://rooms/room" + str(room_num) + ".tscn"
		current_scene = load(current_room)
		room_instance = current_scene.instantiate()
		add_child(room_instance)
		var Rarea := room_instance.get_node("right_area") as Node2D
		character.global_position = Rarea.global_position
		#await get_tree().create_timer(0.5).timeout
		
		
