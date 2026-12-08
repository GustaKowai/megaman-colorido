extends Node2D
@onready var fita_line: HBoxContainer = %Fita_line
@onready var disquete_line: HBoxContainer = %Disquete_line
@onready var label_fita: Label = %Label_fita
@onready var label_disquete: Label = %Label_disquete
@onready var label_time: Label = $VBoxContainer/label_time

@export_enum("verde","magenta","azul","amarelo","vermelho") var line_color:String

func _ready() -> void:
	change_color(fita_line)
	change_color(disquete_line)
	change_color(label_time)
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
