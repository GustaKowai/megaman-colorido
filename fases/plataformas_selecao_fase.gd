extends TileMapLayer
@export_enum("verde","magenta","azul","amarelo","vermelho") var stage_color:String

func _ready() -> void:
	match stage_color:
		"verde":
			if PlayerManager.green_power:
				visible = true
		"magenta":
			if PlayerManager.magent_power:
				visible = true
		"azul":
			if PlayerManager.blue_power:
				visible = true
		"amarelo":
			if PlayerManager.yellow_power:
				visible = true
		"vermelho":
			pass
