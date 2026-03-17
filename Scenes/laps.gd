extends Area2D

var lap = 0


func _on_body_entered(body: Node2D) -> void:
	lap +=1;
	if lap == 1:
		$"../Path2D".spawn_random_coins()
	if lap == 2:
		get_tree().change_scene_to_file("res://Scenes/win.tscn")
