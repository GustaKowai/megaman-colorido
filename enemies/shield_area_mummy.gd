extends CollisionShape2D
@export var mummy:AnimatedSprite2D
var initial_position:float

func _ready() -> void:
	initial_position = position.x


func _process(delta: float) -> void:
	var direction: int = 1
	if mummy.flip_h:
		direction = -1
	position.x = direction*initial_position
