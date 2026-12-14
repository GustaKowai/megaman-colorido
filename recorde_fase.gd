extends Node2D
@onready var fita_line: HBoxContainer = %Fita_line
@onready var disquete_line: HBoxContainer = %Disquete_line
@onready var label_fita: Label = %Label_fita
@onready var label_disquete: Label = %Label_disquete
@onready var label_time: Label = %label_time
@onready var time_theme: TextureRect = %time_theme
@export var ui_color: Array[Texture2D]
@export var time_color: Array[Texture2D]
@export_enum("verde","magenta","azul","amarelo","vermelho") var line_color:String
@onready var ui_theme: TextureRect = %UI_theme

func _ready() -> void:
	change_color(fita_line)
	change_color(disquete_line)
	change_color(label_time)
	change_UI()
	label_fita.text = str(GameManager.recorde_fase_fita[line_color])+"/"+str(GameManager.fita_number_max[line_color])
	label_disquete.text = str(GameManager.recorde_fase_disquete[line_color])+"/"+str(GameManager.disquete_number_max[line_color])
	if GameManager.disquetes_coletados[line_color] == 0:
		disquete_line.visible = false
	label_time.text = GameManager.time_elapsed_string[line_color]
	
func change_color(target):
	match line_color:
		"verde":
			target.modulate = Color(Color(0.0, 1.825, 0.0, 1.0))
		"magenta":
			target.modulate = Color(Color(1.825, 0.0, 1.231, 1.0))
		"azul":
			target.modulate = Color(Color(0.0, 1.643, 1.825))
		"amarelo":
			target.modulate = Color(Color(1.825, 1.769, 0.0, 1.0))
		"vermelho":
			target.modulate = Color(Color(1.825, 0.0, 0.0, 1.0))
func change_UI():
	match line_color:
		"verde":
			ui_theme.texture = ui_color[0]
			time_theme.texture = time_color[0]
		"magenta":
			ui_theme.texture = ui_color[1]
			time_theme.texture = time_color[1]
		"azul":
			ui_theme.texture = ui_color[2]
			time_theme.texture = time_color[2]
		"amarelo":
			ui_theme.texture = ui_color[3]
			time_theme.texture = time_color[3]
		"vermelho":
			ui_theme.texture = ui_color[4]
			time_theme.texture = time_color[4]
		_:
			ui_theme.texture = ui_color[5]
			time_theme.texture = time_color[4]
