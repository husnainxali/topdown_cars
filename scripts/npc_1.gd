extends Area2D

var speed = 300
@export var textures: Array[Texture2D]
@onready var sprite: Sprite2D = $killzone/cars

func _ready() -> void:
	speed = randf_range(250,380)
	sprite.frame = randi() % (sprite.hframes * sprite.vframes)

func _process(delta: float) -> void:
	position.y += speed*delta
	if position.y > 800:
		queue_free()
