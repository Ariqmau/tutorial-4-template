extends Node2D

@export var fly_scene: PackedScene


func _ready():
	repeat()


func spawn():
	var spawned = fly_scene.instantiate()
	get_parent().add_child.call_deferred(spawned)

	var spawn_pos = global_position
	spawn_pos.y = spawn_pos.y + randf_range(-200, 200)

	spawned.global_position = spawn_pos


func repeat():
	spawn()
	await get_tree().create_timer(1.5).timeout
	repeat()
