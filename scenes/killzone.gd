extends Area2D

func _on_body_entered(body: Node2D) -> void:
	print ("you died")
	Engine.time_scale = 0.6
	body.die()
	await get_tree().create_timer(1.0).timeout
	Engine.time_scale = 1 
	get_tree().reload_current_scene()
