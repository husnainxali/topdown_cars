extends Node

var npc_scene = preload("res://scenes/npc_1.tscn")


func _on_timer_timeout() -> void:
	var npc_1 = npc_scene.instantiate()  
	npc_1.position = Vector2(randf_range(200,800),-50)
	add_child(npc_1)
