extends Control


# Called when the node enters the scene tree for the first time.
func _physics_process(delta: float) -> void:
	$TextureRect/Label2.text = "Score: " + str(Score.score)
	if Input.is_action_just_pressed("space_bar"):
		get_tree().change_scene_to_file("res://Scenes/level.tscn")
		Score.score= 0
		$AudioStreamPlayer.loop = true
