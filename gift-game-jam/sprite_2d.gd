extends Sprite2D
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
	area.queue_free()
	score_label.text = "Score: " + str(score)
