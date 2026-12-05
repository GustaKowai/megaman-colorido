extends State
class_name ShieldEnemy

@onready var raycast_v: RayCast2D = $"../../RayCastVertical"
@onready var raycast_h: RayCast2D = $"../../RayCastHorizontal"

@export var shield_type:PackedScene
@export var shield_time_max:float
var shield_time

func Enter():
	#target.velocity *= 0
	shield_time = shield_time_max
	if target.is_in_group("Player"):
		target.animation_player.play("shield")
	if target.is_in_group("Enemy"):
		target.sprite.play("shield")
	var shield:Shield = shield_type.instantiate()
	shield.damage_to="Player"
	target.add_child(shield)
	
func Update(delta: float):
	shield_time -= delta
	if shield_time <= 0:
		end_shield()
		
func Physics_update(_delta: float):
	raycast_v.force_raycast_update()
	#enemy.velocity.x = direction * enemy.speed
	if not raycast_v.is_colliding():
		raycast_v.enabled = false
		target.velocity *= -1
		change_direction()
		#if target.sprite:	
			#target.sprite.play("idle")
	if raycast_h.is_colliding():
		target.velocity *= -1
		change_direction()
		#if target.sprite:
			#target.sprite.play("idle")
		
func end_shield():
	if !target.is_on_floor():
		Transitioned.emit(self,"fall")
	if target.velocity.is_zero_approx():
		Transitioned.emit(self,"idle")
	else:
		Transitioned.emit(self,"walk")
		
func Exit():
	var childrens = target.get_children()
	for child in childrens:
		if child is Shield:
			child.queue_free()

func change_direction():
	#direction = -direction
	raycast_v.position.x = -raycast_v.position.x
	raycast_h.position.x = -raycast_h.position.x
	raycast_h.target_position.x *= -1
	target.sprite.flip_h = target.velocity.x < 0
