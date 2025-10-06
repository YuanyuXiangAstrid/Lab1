extends Sprite2D

var pepsi = 1000

@export var speed = 1

func _ready():
	print(pepsi)
	
func _process(delta: float) -> void:
	position.x = position.x + 1
	print(position)
