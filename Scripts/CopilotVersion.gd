extends Label

# Movement speed
var speed = 200.0

# Direction vector (diagonal movement)
var direction = Vector2(1, 1)

func _ready():
	# Optional: Set initial position
	position = Vector2(100, 100)

func _process(delta):
	# Move the label
	position += direction * speed * delta
	
	# Get the viewport size
	var viewport_size = get_viewport_rect().size
	
	# Get the label's size
	var label_size = size
	
	# Check if the label hits the left or right edge
	if position.x <= 0 or position.x + label_size.x >= viewport_size.x:
		direction.x *= -1
		# Clamp position to prevent getting stuck outside bounds
		position.x = clamp(position.x, 0, viewport_size.x - label_size.x)
	
	# Check if the label hits the top or bottom edge
	if position.y <= 0 or position.y + label_size.y >= viewport_size.y:
		direction.y *= -1
		# Clamp position to prevent getting stuck outside bounds
		position.y = clamp(position.y, 0, viewport_size.y - label_size.y)
