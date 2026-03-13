extends RigidBody2D
var speed = 100.0
var rotation_speed = 1.0

func _ready() -> void:
	$Sprite2D.scale = Vector2(0.01, 0.01)
	$CollisionPolygon2D.scale = Vector2(0.09, 0.09)
	$CollisionPolygon2D.position = Vector2(0.0, -1.0)
func _physics_process(delta):
	# Steering (Left/Right)
	var steer_direction = Input.get_axis("left", "right")
	rotation += steer_direction * rotation_speed * delta

	# Acceleration (Up/Down)
	var direction = Vector2.UP.rotated(rotation)
	if Input.is_action_pressed("down"):
		linear_velocity = direction * speed
	elif Input.is_action_pressed("up"):
		linear_velocity = direction * -speed / 2 # Slower in reverse
	else:
		linear_velocity = linear_velocity.move_toward(Vector2.ZERO, speed * delta)
