extends Node2D

@export var nextSceneName: String = "Level1"
@export var waitTime: float = 1.0


func _ready():
	await get_tree().create_timer(waitTime).timeout
	var path = "res://scenes/" + nextSceneName + ".tscn"
	get_tree().change_scene_to_file(path)
