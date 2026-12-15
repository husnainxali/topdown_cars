extends Area2D
var speed = 200
@onready var game = get_parent()

func _process(delta: float) -> void:
	position.y += speed * delta
	if position.y > 800:
		queue_free()

func _on_body_entered():
	get_parent().update_score()
	queue_free()
