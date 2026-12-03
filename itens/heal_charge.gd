extends Area2D
@export var cura:int = 1


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		PlayerManager.recovery_heal.emit(cura)
	queue_free()
