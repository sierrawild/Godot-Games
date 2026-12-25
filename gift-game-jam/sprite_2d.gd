extends Sprite2D

# score
var score: int = 0
@onready var score_label = $"../CanvasLayer/ScoreLabel"




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	score_label.text = "Score: " + str(score)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position = get_global_mouse_position()


func _on_area_2d_area_entered(area: Area2D) -> void:
	score += 1
	score_label.text = "Score: " + str(score)
	# food position borders
	var screen_size = get_viewport_rect().size
	var sprite = area.get_node('Sprite2D')
	var half_size = sprite.get_rect().size * sprite.scale / 2
	
	area.position = Vector2(
		randf_range(half_size.x, screen_size.x - half_size.x),
		randf_range(half_size.y, screen_size.y - half_size.y)
	)
