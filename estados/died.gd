extends State
class_name DiedState
var sprite
@onready var die_sound: AudioStreamPlayer = $die_sound
var morreu:bool = false

func Enter():
	target.modulate = Color(3.294, 3.294, 3.294, 1.0)
	target.scale.x = 1
	target.scale.y = 1
	morreu = true
	target.velocity.x = 0
	target.velocity.y = 0
	
	#get_parent().print_tree_pretty()
	#print_debug("died")
	die_sound.play()
	if target.is_in_group("Player"):
		target.set_collision_mask_value(2,false)
		target.disable_transform()
		target.animation_player.play("die")
	if target.is_in_group("Enemy"):
		sprite = target.sprite
		target.sprite.play("die")


func _on_animated_sprite_2d_animation_finished() -> void:
	if not morreu:
		return
	if sprite.animation == "die":
		target.queue_free()
