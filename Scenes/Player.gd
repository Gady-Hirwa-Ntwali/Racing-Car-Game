extends RigidBody2D
var speed = 100.0
var rotation_speed = 3.0
var seconds_passed = 0 
var life = 6

func _ready() -> void:
	$Sprite2D.scale = Vector2(0.01, 0.01)
	$CollisionPolygon2D.scale = Vector2(0.1, 0.1)
	$CollisionPolygon2D.position = Vector2(0.0, -1.0)
	$StaticDetecter/CollisionShape2D.scale = Vector2(0.5,1.6)
	$StaticDetecter.connect("collision", _on_static_collision)
	
func _on_static_collision():
	life -=1
	print("remain life: ", life)
	get_tree().call_group("ui", "_set_life",life)
	if life <=0:
		get_tree().change_scene_to_file("res://Scenes/game_over.tscn")	

func _physics_process(delta):
	# Steering (Left/Right)
	if linear_velocity.length() >=4:
		var steer_direction = Input.get_axis("left", "right")
		rotation += steer_direction * rotation_speed * delta
	if linear_velocity.length() <= -4:
		var steer_direction = Input.get_axis("left", "right")
		rotation += steer_direction * rotation_speed * delta	


	var direction = Vector2.UP.rotated(rotation)
	if Input.is_action_pressed("down"):
		linear_velocity = direction * speed /2
	elif Input.is_action_pressed("up"):
		linear_velocity = direction * -speed /2
	else:
		linear_velocity = linear_velocity.move_toward(Vector2.ZERO, speed * delta)
		
func _on_Timer_timeout():
	seconds_passed += 1
	var hours = int(seconds_passed / 3600)
	var minutes = int((seconds_passed % 3600) / 60)
	var seconds = int(seconds_passed % 60)

	# Format with leading zeros
	var time_str = "%02d:%02d:%02d" % [hours, minutes, seconds]
	print(time_str)
