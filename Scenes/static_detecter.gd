extends Area2D
signal collision
func _on_body_entered(body: Node2D) -> void:
	
	if body is StaticBody2D:
		print("static collision")
		collision.emit()
