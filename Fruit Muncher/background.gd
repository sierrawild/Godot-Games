extends Node2D

func _draw() -> void:
	var spacing = 125
	draw_rect(get_viewport_rect(), Color("b5f6f9ff"))
	for y in range(0, get_viewport_rect().size.y, spacing):
		var offset = 0
		if y % 2 == 0:
			offset = spacing/2
		for x in range(0, get_viewport_rect().size.x, spacing):
			draw_circle(Vector2(x - offset, y),35, Color("b6faceff"))

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
