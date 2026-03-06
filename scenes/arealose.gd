extends Area2D

@export var sceneName: String = "LoseScreen"


func _on_Area_Trigger_body_entered(body):
	if body.name == "Player":
		var path = "res://scenes/" + sceneName + ".tscn"
		get_tree().call_deferred("change_scene_to_file", path)
