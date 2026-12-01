extends IdleEnemy

@onready var animated_sprite_2d: AnimatedSprite2D = $"../../AnimatedSprite2D"

@onready var timer: Timer = $Timer


func Enter():
	super()
	animated_sprite_2d.flip_h = not animated_sprite_2d.flip_h
	timer.start()
	
	
func _on_timer_timeout() -> void:
	Transitioned.emit(self, "dash")

func Physics_update(_delta: float):
	if not target.is_on_floor():
		Transitioned.emit(self, "fall")
