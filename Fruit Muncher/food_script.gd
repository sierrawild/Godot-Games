extends Area2D

var fruit_textures: Array[Texture2D] = []

@onready var food_sprite = $Sprite2D.texture

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# loading sprite names from dir
	var folder = "res://assets/sprites/food/"
	var fruits_names = ResourceLoader.list_directory(folder)
	for fruit in fruits_names:
		var full_path = folder.path_join(fruit)
		var texture = load(full_path)
		if texture is Texture2D:
			fruit_textures.append(texture)
	
	# chose random texture for the food
	choose_fruit()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func choose_fruit():
	food_sprite = fruit_textures.pick_random()
	$Sprite2D.texture = food_sprite
