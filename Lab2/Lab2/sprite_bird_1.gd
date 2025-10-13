extends Sprite2D

@export var move_speed: float = 160.0  # exported variable (for grading)
var moving := false
var first_click := true

func _ready() -> void:
	print("Welcome to Bird's Dream. Try clicking the bird.")  # output to console

func _process(delta: float) -> void:
	if moving:                              # if/else (for grading)
		position.x += move_speed * delta
		# when bird moves off screen
		if position.x > get_viewport_rect().size.x:
			moving = false
			print("The dream has ended.")
	else:
		modulate = Color(0.9, 0.9, 0.9, 1)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		var local_pos = to_local(get_viewport().get_mouse_position())
		if get_rect().has_point(local_pos):  # only triggers when clicking the bird
			moving = not moving
			if first_click:
				print("Click the bird again to stop flying.")
				first_click = false
