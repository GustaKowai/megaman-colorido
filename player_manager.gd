extends Node
var player_dash_cooldown:float
var player_heal_bar:int
var dash_cooldown:float
var player_jump_max: int
@warning_ignore("unused_signal")
signal update_maximum #Usado em ui_jogador, emitido em heal
signal heal_update_signal #Usado em ui_jogador, emitido em heal
@warning_ignore("unused_signal")
signal jump_update_signal #Usado em ui_jogador, emitido em jump2
@warning_ignore("unused_signal")
signal dash_update_signal #Usado em ui_jogador, emitido em dash
@warning_ignore("unused_signal")
signal change_UI_color #Usando em ui_jogador, emitido em protagonist
signal update_avaiable_color(color:String)
@warning_ignore("unused_signal")
signal recovery_heal()
var green_power:bool = false
var magent_power:bool = false
var blue_power:bool = false
var yellow_power:bool = false
signal new_power
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	heal_update_signal.connect(heal_change)
	update_avaiable_color.connect(change_player_avaiable_colors)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func heal_change(value):
	player_heal_bar = value

func change_player_avaiable_colors(color:String):
	match color:
		"green":
			green_power = true
		"magent":
			magent_power = true
		"blue":
			blue_power = true
		"yellow":
			yellow_power = true
	new_power.emit()
