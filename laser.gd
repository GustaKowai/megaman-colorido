extends Node2D
@onready var laser: AnimatedSprite2D = $Laser

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_button_pressed() -> void:
	laser.visible = false
	laser.process_mode = Node.PROCESS_MODE_DISABLED
