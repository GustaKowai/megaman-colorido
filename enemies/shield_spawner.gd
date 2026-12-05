extends Node
@export var target:Enemy
@export var shield_time_max:float
@export var shield_cooldown:float
@export var shield_type:PackedScene
var shield_time:float = 0
var have_shield:bool = false


func create_shild():
	print_debug("criou o escudo")
	have_shield = true
	shield_time = shield_time_max
	if target.is_in_group("Player"):
		target.animation_player.play("shield")
	if target.is_in_group("Enemy"):
		target.sprite.play("shield")
	var shield:Shield = shield_type.instantiate()
	shield.damage_to="Player"
	target.add_child(shield)
	
func _process(delta: float) -> void:
	shield_time -= delta
	if shield_time <= 0:
		if have_shield:
			end_shield()
		else:
			create_shild()

func end_shield():
	print_debug("terminou o escudo")
	have_shield = false
	shield_time = shield_cooldown
	var childrens = target.get_children()
	for child in childrens:
		if child is Shield:
			child.queue_free()
