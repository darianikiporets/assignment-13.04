extends Node2D

var num_points = 100

func _ready() -> void:
	$clicker.pressed.connect(_on_clicker_pressed)
	_on_clicker_pressed()
	pass

func _process(delta: float) -> void:	

	pass
	
		

func _on_clicker_pressed() -> void:
	var button = $clicker
	print("Button pressed!")
	queue_redraw()
	
	pass
	

	
func _draw() -> void:
	var radius = randf_range(20, 150)
	var eyes = randf_range(10, 13)
	var position = randf_range(320, 450)
	for i in range(0, 10):
		draw_circle(Vector2(450,320), radius, Color.from_hsv(randf_range(0, 1), 1, 1))
	for i in range(2,6):
		draw_circle(Vector2(420,320), eyes, Color.BLACK)
		draw_circle(Vector2(490,320), eyes, Color.BLACK)
	draw_line(Vector2(200,200), Vector2(200, 200), Color.BLACK, 10)
		
#cool thing ig		
	var r = 100
	
	var theta_inc = PI * 2.0 / float(num_points * 2)
	
	for i in range(num_points * 2):
		if i % 2 == 0:
			r = 100
		else:
			r = 200
		var theta = i * theta_inc
		var x = cos(theta) * r
		var y = sin(theta) * r
		if i % 2 == 0:
			r = 200
		else:
			r = 100
		var theta1 = (i + 1) * theta_inc
		var x1 = cos(theta1) * r
		var y1 = sin(theta1) * r
		
		var c = Color.from_hsv(randf_range(0, 1), 1, 1)

		draw_line(Vector2(300,200), Vector2(x1, y1), c, 10)
		
	
