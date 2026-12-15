extends CanvasLayer
@onready var animation: AnimationPlayer = $"/root/TransitionManager/transition_animation"


func change_scene(to_scene_path: String):
	animation.play("fade_in")
	await animation.animation_finished
	
	get_tree().change_scene_to_file(to_scene_path)
	
	animation.play("fade_out")
