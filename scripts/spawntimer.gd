extends Timer

@export var npc_scene: PackedScene

const lanes := [208, 325, 452, 564]
var last_lane := -1

func _ready() -> void:
	timeout.connect(spawn_car)

func spawn_car() -> void:
	var lane := randi() % lanes.size()
	if lane == last_lane:
		lane = (lane + 1) % lanes.size()
	last_lane = lane

	var car = npc_scene.instantiate()
	car.position = Vector2(lanes[lane], -100)
	add_child(car)

	wait_time = randf_range(0.6, 1.5)
