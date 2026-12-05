extends Shield
@onready var shield_sprite: AnimatedSprite2D = $shield_sprite

func _ready() -> void:
	print_debug("fui criado")


func _on_area_entered(area: Area2D) -> void:
	super(area)
	if area.get_parent() is Bullet:
		shield_sprite.play("hit")
