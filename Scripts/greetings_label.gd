extends Label
var xVelocity = 150 # 150 pixels per second to the right
var yVelocity = 120 # Similar
var velocity = Vector2(xVelocity, yVelocity)
var screen_size_x 
var screen_size_y
var label_size_x 
var label_size_y

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text = "Go Go Godot!"
	screen_size_x = get_viewport_rect().size.x
	screen_size_y = get_viewport_rect().size.y
	label_size_x = size.x
	label_size_y = size.y

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position += velocity * delta
	
	# Bounce off Left/Right Edges
	
	if position.x < 0 or position.x + label_size_x > screen_size_x:
		velocity.x *= -1
		position.x = clamp(position.x, 0, screen_size_x - label_size_x)
	if position.y < 0 or position.y  + label_size_y > screen_size_y:
		velocity.y *= -1
		position.y = clamp(position.y, 0, screen_size_y - label_size_y)
	
