extends Area2D

var speed = 300

@onready var main_scene = get_parent()

func _process(delta: float) -> void:
	position.y += speed*delta
	if position.y > 800:
		queue_free()
