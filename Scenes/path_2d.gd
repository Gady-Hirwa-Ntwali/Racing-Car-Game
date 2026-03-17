extends Path2D

# Drag your coin.tscn here in the Inspector
@export var coin_scene: PackedScene = load("res://Scenes/coins.tscn") 
@export var coin_count: int = 40

func _ready():
	randomize()
	spawn_random_coins()

func spawn_random_coins():
	var path_follow = $PathFollow2D
	var player = get_tree().get_first_node_in_group("Player")  # add player to "player" group
	print("Player found: ", player)
	var spawned = 0
	var attempts = 0
	
	while spawned < coin_count and attempts < coin_count * 3:
		attempts += 1
		path_follow.progress_ratio = randf()
		
		# Skip if too close to player spawn
		if player and path_follow.global_position.distance_to(player.global_position) < 150:
			continue
		
		var new_coin = coin_scene.instantiate()
		new_coin.global_position = path_follow.global_position
		$"../coins".add_child.call_deferred(new_coin)
		await get_tree().create_timer(0.01).timeout
		if is_instance_valid(new_coin):
			new_coin.enable_collection()
		spawned += 1
