extends ShootEnemy
@export var bullet_explosion:PackedScene
@export var bullet_bomba:PackedScene
@export var bullet_laser:PackedScene

func Enter():
	if enemy.sprite:
		enemy.sprite.play("shoot")
	if audio_stream_player.stream:
		audio_stream_player.play()
	#print_debug("atirei!")
	var b = bullet.instantiate()
	if enemy.sprite.flip_h:
		b.speed *= -1
	b.transform = mira.global_transform
	b.modulate = Color(2.253, 2.184, 0.0)
	get_tree().get_first_node_in_group("Fase").add_child(b)
	timer.start()
	if bullet_explosion:
		var be = bullet_explosion.instantiate()
		get_tree().get_first_node_in_group("Fase").add_child(be)
		be.transform = mira.global_transform
		be.modulate = Color(2.253, 2.184, 0.0)
		change_bullet()

func change_bullet():
	if bullet == bullet_laser:
		bullet = bullet_bomba
	else:
		bullet = bullet_laser
