extends DashEnemy

@export var hurtbox:HurtBox

func _on_timer_timeout():
	Transitioned.emit(self, "idle")

func Enter():
	direction *= -1
	hurtbox.invulnerability = true
	super()

func Exit():
	hurtbox.invulnerability = false
	super()
