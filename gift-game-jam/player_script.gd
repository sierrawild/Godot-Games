extends Sprite2D

var score: int = 0
var has_won: bool = false
# Labels
@onready var score_label = $"../CanvasLayer/ScoreLabel"
@onready var congrats = $"../congrats"

# sound
var counting_sounds = []
@onready var pop_sounds = $"Pop Sounds".get_children()

# player textures
var player_texture = []
var player_index = 0

# start scree
var game_started = false
@onready var start_label = $"../CanvasLayer/click"
@onready var overlay = $"../CanvasLayer/overlay"
@onready var overlay2 = $"../overlay2"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	score_label.text = "Score: " + str(score)
	
	# make sure congrats is not visible
	congrats.visible = false
	
	# loading dounting sounds
	var number_folder = "res://assets/sounds/counting/"
	for n in range (1,11):
		var file_path = number_folder.path_join(str(n) + ".ogg")
		counting_sounds.append(load(file_path))
		
	# loading player textures
	var round_path = "res://assets/sprites/animals/Round/"
	var square_path = "res://assets/sprites/animals/Square/"
	var filenames = ResourceLoader.list_directory(round_path)
	filenames.sort()
	for i in filenames:
		player_texture.append(load(round_path.path_join(i)))
		player_texture.append(load(square_path.path_join(i)))
	player_index = randi_range(0, player_texture.size()-1)
	$".".texture = player_texture[player_index]

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#if has_won:
	#	return
	position = get_global_mouse_position()

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_LEFT or event.button_index == MOUSE_BUTTON_RIGHT and game_started == false:
			game_started = true
			start_label.visible = false
			overlay.visible = false
			return
		if event.button_index == MOUSE_BUTTON_LEFT:
			#player_index = (player_index + 1) % player_texture.size() # old version
			player_index = posmod(player_index + 1, player_texture.size())
			$new_character.play()
		if event.button_index == MOUSE_BUTTON_RIGHT:
			#player_index = (player_index - 1) % player_texture.size() # old version
			player_index = posmod(player_index - 1, player_texture.size())
			$new_character.play()
		$".".texture = player_texture[player_index]

func win(wining_score, curent_score):
	if curent_score >= wining_score:
		# particle placement
		var screen_size = get_viewport_rect().size
		$"../confetti/Confetti".position.x = screen_size.x * 0.5
		$"../confetti/Confetti".position.y = screen_size.y * 0.6
		
		$"../confetti/Confetti2".position.x = screen_size.x * 0.25
		$"../confetti/Confetti2".position.y = screen_size.y * 0.8
		
		$"../confetti/Confetti3".position.x = screen_size.x * 0.75
		$"../confetti/Confetti3".position.y = screen_size.y * 0.8
		
		has_won = true
		congrats.visible = true
		overlay2.visible = true
		overlay2.size = screen_size
		overlay2.position = Vector2.ZERO
		await get_tree().create_timer(0.5).timeout
		$congrats.play()
		$"../confetti/Confetti".emitting = true
		$"../confetti/Confetti2".emitting = true
		$"../confetti/Confetti3".emitting = true
		await get_tree().create_timer(3.0).timeout
		reset_game()
		
func reset_game():
	score = 0
	has_won = false
	congrats.visible = false
	score_label.text = "Score: " + str(score)
	$new_game.play()
	overlay2.visible = false
	

# Fruit behaviour
func calculate_random_pos(screen_size: Vector2, half_size: Vector2) -> Vector2:
	return Vector2(randf_range(half_size.x, screen_size.x - half_size.x),
	randf_range(half_size.y, screen_size.y - half_size.y))
					
func _on_area_2d_area_entered(area: Area2D) -> void:
	if has_won or game_started == false:
		return
	score += 1
	# play sound
	$counting.stream = counting_sounds[score - 1]
	$counting.play()
	
	win(10, score)
	
	area.choose_fruit()
	pop_sounds.pick_random().play()
	score_label.text = "Score: " + str(score)
	# food position borders
	var screen_size = get_viewport_rect().size
	var sprite = area.get_node('Sprite2D')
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
