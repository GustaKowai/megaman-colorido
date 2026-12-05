extends WalkEnemy
@onready var timer = $Timer
@onready var raycast_v: RayCast2D = $"../../RayCastVertical"
@onready var raycast_h: RayCast2D = $"../../RayCastHorizontal"

func Enter():
	change_direction()
	raycast_v.enabled = true
	super()
	timer.start()

func _on_timer_timeout():
	Transitioned.emit(self,"shield")

func Exit():
	pass

func Physics_update(_delta: float):
	super(_delta)
	raycast_v.force_raycast_update()
	#enemy.velocity.x = direction * enemy.speed
	if not raycast_v.is_colliding():
		raycast_v.enabled = false
		#timer.stop()
		change_direction()
		#Transitioned.emit(self,"idle")
	if raycast_h.is_colliding():
		change_direction()

func change_direction():
	direction = -direction
	raycast_v.position.x = -raycast_v.position.x
	raycast_h.position.x = -raycast_h.position.x
	raycast_h.target_position.x *= -1
	enemy.sprite.flip_h = direction < 0
