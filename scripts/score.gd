extends Label

func update_score():
	print("+score")
	Global.score += 1
	$score.text = "score: " + str(Global.score)
