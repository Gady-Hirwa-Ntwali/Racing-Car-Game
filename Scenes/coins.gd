extends Area2D

var can_collect = false
var add_coin:= 0

func _ready() -> void:
	$Sprite2D.scale = Vector2(0.02, 0.02)
	$CollisionShape2D.scale = Vector2(0.008, 0.008)
	$CollisionShape2D.position = Vector2(0, 0)
func enable_collection() -> void:
	can_collect = true
	# Check if player is already overlapping RIGHT NOW
	for body in get_overlapping_bodies():
		if body.name == "Player":
			collect()
			return

func _on_body_entered(body: Node) -> void:
	print("Overlapping at enable time: ", body.name, " pos: ", global_position, " player pos: ", body.global_position, " distance: ", global_position.distance_to(body.global_position))
	if not can_collect:
		return
	if body.name == "Player":
		collect()

func collect() -> void:
	$AudioStreamPlayer2D.play()
	$Sprite2D.hide()
	await get_tree().create_timer(1).timeout
	print("Coin collected!")
	Score.score +=1
	queue_free()
