extends ShootEnemy
@export var bullet_explosion:PackedScene

func Enter():
	super()
	if bullet_explosion:
		var be = bullet_explosion.instantiate()
		get_tree().get_first_node_in_group("Fase").add_child(be)
		be.transform = mira.global_transform
