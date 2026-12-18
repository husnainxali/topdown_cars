extends AnimatableBody2D

var speed = 300
@export var textures: Array[Texture2D]
@onready var sprite: Sprite2D = $killzone/cars

func _ready() -> void:
	speed = 300 
	sprite.frame = randi() % (sprite.hframes * sprite.vframes)

func _physics_process(delta: float) -> void:
	position.y += speed*delta
	if position.y > 800:
		queue_free()
