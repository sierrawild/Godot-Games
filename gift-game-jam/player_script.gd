extends Sprite2D

# score
var score: int = 0
@onready var score_label = $"../CanvasLayer/ScoreLabel"
# sound
@onready var pop_sounds = $"Pop Sounds".get_children()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	score_label.text = "Score: " + str(score)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position = get_global_mouse_position()

# Fruit behaviour
func calculate_random_pos(screen_size: Vector2, half_size: Vector2) -> Vector2:
	return Vector2(randf_range(half_size.x, screen_size.x - half_size.x),
	randf_range(half_size.y, screen_size.y - half_size.y))
					
func _on_area_2d_area_entered(area: Area2D) -> void:
	score += 1
	area.choose_fruit()
	pop_sounds.pick_random().play()
	score_label.text = "Score: " + str(score)
	# food position borders
	var screen_size = get_viewport_rect().size
	var sprite = area.get_node('Sprite2D')
	var sprite_size = sprite.get_rect().size
	var sprite_half_size = sprite.get_rect().size * sprite.scale / 2
	
	## spawning new fruit
	var minimum_distance = 150
	var valid_pos = false
	var new_psosition
	for try in range(50):
		new_psosition = calculate_random_pos(screen_size, sprite_half_size)
		# check if it's not to close to the player
		if new_psosition.distance_to(position) < minimum_distance:
			continue
		valid_pos = true
		
		# check if it's not to close to other fruit
		for fruit in get_tree().get_nodes_in_group("fruits_g"):
			if fruit == area:
				continue
			if new_psosition.distance_to(fruit.position) < minimum_distance:
				valid_pos = false
				break
		if valid_pos:
			break
			
	area.position = new_psosition
