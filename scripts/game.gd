extends Node
var screen_size : Vector2i
var scroll = 0
var scroll_speed :int = 4
var npc_scene = preload("res://scenes/npc_1.tscn")
var coin_scene = preload("res://scenes/coin.tscn")
func _ready() -> void:
	screen_size = get_window().size
	
func _on_timer_timeout() -> void:
	var npc_1 = npc_scene.instantiate()  
	npc_1.position = Vector2(randf_range(160,660),-50)
	add_child(npc_1)

func _process(_delta: float) -> void:
	scroll += scroll_speed
	if scroll >= screen_size.y:
		scroll = 0 
		
	$road.position.y = +scroll

func update_score():
	print("+score")
	Global.score += 1
	$score.text = "score: " + str(Global.score)


func _on_coin_timer_timeout() -> void:
	var coin = coin_scene.instantiate()
	coin.position = Vector2(randf_range(160,800),-50)
	add_child(coin)
