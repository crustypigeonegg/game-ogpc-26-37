extends Node

@onready var UI: CanvasLayer = $UI


func change_paint(change: int):
	UI.paint_change(change)
