extends Enemy
@onready var mira: Marker2D = %mira

func _ready() -> void:
	super()
	if sprite.flip_h:
		mira.position.x *= -1
