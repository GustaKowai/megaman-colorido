extends Node2D
@export_enum("verde","magenta","azul","amarelo","vermelho") var stage_color:String
@export var cenario_verde:Texture2D
@export var cenario_magenta:Texture2D
@export var cenario_azul:Texture2D
@export var cenario_amarelo:Texture2D
@export var cenario_vermelho:Texture2D
@onready var geral: Sprite2D = $geral
@onready var cenario_fase: Sprite2D = $geral/Parallax2D3/cenario_fase
@onready var nuvem: Sprite2D = $geral/Parallax2D2/nuvem
@onready var sol: Sprite2D = $geral/Parallax2D/Sol
@onready var borda: Sprite2D = $borda

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	change_cenario(geral)
	check_visibilities(stage_color)
	check_recordes()
	PlayerManager.update_avaiable_color.connect(check_visibilities)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func change_color(target):
	match stage_color:
		"verde":
			target.modulate = Color(Color(0.0, 1.825, 0.0, 1.0))
			#cenario_fase.texture = cenario_verde
		"magenta":
			target.modulate = Color(Color(1.825, 0.0, 1.231, 1.0))
			#cenario_fase.texture = cenario_magenta
		"azul":
			target.modulate = Color(Color(0.0, 1.643, 1.825, 1.0))
			#cenario_fase.texture = cenario_azul
		"amarelo":
			target.modulate = Color(Color(1.825, 1.769, 0.0, 1.0))
			#cenario_fase.texture = cenario_amarelo
		"vermelho":
			target.modulate = Color(Color(1.825, 0.0, 0.0, 1.0))
			#cenario_fase.texture = cenario_vermelho

func check_visibilities(_color):
	match stage_color:
		"verde":
			if PlayerManager.green_power:
				change_color(geral)
				change_color(borda)
			cenario_fase.visible = true
		"magenta":
			if PlayerManager.magent_power:
				change_color(geral)
				change_color(borda)
				#cenario_fase.visible = true
			if PlayerManager.green_power:
				cenario_fase.visible = true
		"azul":
			if PlayerManager.blue_power:
				change_color(geral)
				change_color(borda)
				#cenario_fase.visible = true
			if PlayerManager.magent_power:
				cenario_fase.visible = true
		"amarelo":
			if PlayerManager.yellow_power:
				change_color(geral)
				change_color(borda)
				#cenario_fase.visible = true
			if PlayerManager.blue_power:
				cenario_fase.visible = true
		"vermelho":
			pass
			
func check_recordes():
	if GameManager.recorde_fase_disquete[stage_color] >= GameManager.disquete_number_max[stage_color]:
		sol.visible = true
	if GameManager.recorde_fase_fita[stage_color] >= GameManager.fita_number_max[stage_color]:
		nuvem.visible = true

func change_cenario(_target):
	match stage_color:
		"verde":
			cenario_fase.texture = cenario_verde
		"magenta":
			cenario_fase.texture = cenario_magenta
		"azul":
			cenario_fase.texture = cenario_azul
		"amarelo":
			cenario_fase.texture = cenario_amarelo
		"vermelho":
			cenario_fase.texture = cenario_vermelho
