extends Control

const Play_Scene := "res://scenes/main.tscn"

func _ready() -> void:
	find_child("Button", true, false).pressed.connect(_Play)
	find_child("Button2", true, false).pressed.connect(_Quit)


func _Play() -> void:
	get_tree().change_scene_to_file(Play_Scene)
	
func _Quit() -> void:
	get_tree().quit()
