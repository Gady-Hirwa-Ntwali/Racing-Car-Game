extends Control


# Called when the node enters the scene tree for the first time.
func _physics_process(delta: float) -> void:
	$Label2.text = "Score: " + str(Score.score)
	if Input.is_action_just_pressed("space_bar"):
		Score.score = 0;
		get_tree().change_scene_to_file("res://Scenes/level.tscn")
		
