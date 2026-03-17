extends Control
var rotation_speed = 3.0
var seconds_passed = 0 
var anotherlife = load("res://Life/rectangle.png")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Timer.wait_time = 1.0   # 1 second
	$Timer.autostart = true
	$Timer.one_shot = false
	$Timer.start()
	$Timer.timeout.connect(_on_Timer_timeout)
func _on_Timer_timeout():
	seconds_passed += 1
	var hours = int(seconds_passed / 3600)
	var minutes = int((seconds_passed % 3600) / 60)
	var seconds = int(seconds_passed % 60)

	# Format with leading zeros
	var time_str = "%02d:%02d:%02d" % [hours, minutes, seconds]
	$CanvasLayer/MarginContainer4/Time.text = str(time_str)
	$CanvasLayer/MarginContainer3/Score.text =  "Score: " + str(Score.score)
	
func _set_life(life):
	for child in $CanvasLayer/MarginContainer/HBoxContainer.get_children():
		child.queue_free()
	for i in life:
			var text_rect = TextureRect.new()
			text_rect.texture = anotherlife
			$CanvasLayer/MarginContainer/HBoxContainer.add_child(text_rect)
		
# Called every frame. 'delta' is the elapsed time since the previous frame.
