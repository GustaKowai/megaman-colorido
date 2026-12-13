extends Area2D
@export_enum("green","magent","blue","yellow") var power_color:String
@onready var sprite_2d: AnimatedSprite2D = $Sprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
		sprite_2d.play(power_color)
		check_if_already_have()
		#print_debug(global_position,position)


func _on_body_entered(body: Node2D) -> void:
	#print_debug(body)
	if body.is_in_group("Player"):
		#fly_to(Vector2(0,-100))
		$AnimationPlayer.play("fly")

func check_if_already_have():
	match power_color:
		"green":
			if PlayerManager.green_power:
				queue_free()
				#print_debug("verde ja tem")
		"magent":
			if PlayerManager.magent_power:
				queue_free()
				#print_debug("magenta ja tem")
		"blue":
			if PlayerManager.blue_power: queue_free()
		"yellow":
			if PlayerManager.yellow_power: queue_free()
			

func fly_to(target_global_pos: Vector2):
	var anim = $AnimationPlayer.get_animation("fly")
	# Find the position track (assuming track 0)
	var track_idx = 0 
	# Convert target point to item's local coordinates
	var local_target = get_parent().to_local(target_global_pos)
	# Modify the value of the last keyframe
	anim.track_set_key_value(track_idx, anim.track_get_key_count(track_idx) - 1, local_target)
	$AnimationPlayer.play("fly")
	
func gain_color():
	PlayerManager.update_avaiable_color.emit(power_color)
	queue_free()
	
