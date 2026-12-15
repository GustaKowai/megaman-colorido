extends CanvasLayer

@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var label: Label = %Label_notification
@onready var fita: TextureRect = %Fita
@onready var disquete: TextureRect = %Disquete
@onready var box: TextureRect = $box
@export var box_color:Array[Texture2D]
func _ready() -> void:
	GameManager.item_coletado.connect(pop_in)

func pop_in(coletados,totais,origem,notif_color):
	animation_player.play("pop-in")
	if origem == "disquete":
		change_color(notif_color,disquete)
		disquete.visible = true
		fita.visible = false
	if origem == "fita":
		change_color(notif_color,fita)
		disquete.visible = false
		fita.visible = true
	label.text = str(coletados) + "/" + str(totais)
		
func change_color(notif_color,target):
	match notif_color:
		"verde":
			target.modulate = Color(Color(0.0, 1.825, 0.0, 1.0))
			label.modulate = Color(Color(0.0, 1.825, 0.0, 1.0))
			box.texture = box_color[1]
		"magenta":
			target.modulate = Color(Color(1.825, 0.0, 1.231, 1.0))
			label.modulate = Color(Color(1.825, 0.0, 1.231, 1.0))
			box.texture = box_color[2]
		"azul":
			target.modulate = Color(Color(0.0, 1.643, 1.825))
			label.modulate = Color(Color(0.0, 1.643, 1.825))
			box.texture = box_color[3]
		"amarelo":
			target.modulate = Color(Color(1.825, 1.769, 0.0, 1.0))
			label.modulate = Color(Color(1.825, 1.769, 0.0, 1.0))
			box.texture = box_color[4]
		"vermelho":
			target.modulate = Color(Color(1.825, 0.0, 0.0, 1.0))
			label.modulate = Color(Color(1.825, 0.0, 0.0, 1.0))
			box.texture = box_color[5]
