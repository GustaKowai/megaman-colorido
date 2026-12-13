extends Node
#var tempo_fase:float
@export_enum("verde","magenta","azul","amarelo","vermelho") var color_fase:String
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameManager.tempo_fase[color_fase] = 0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	GameManager.tempo_fase[color_fase] += delta
	#print_debug(GameManager.tempo_fase[color_fase])
