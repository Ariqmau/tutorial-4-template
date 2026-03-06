extends Area2D

@export var speed: float = 800.0
@export var sceneName: String = "LoseScreen"


func _process(delta):
	position.x -= speed * delta


func _on_body_entered(body):
	if body.name == "Player":
		var path = "res://scenes/" + sceneName + ".tscn"
		get_tree().call_deferred("change_scene_to_file", path)
