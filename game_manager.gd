extends Node

#opçoes jogador:
var pulo_controlavel:bool = true
var is_fullscreen:bool = true

func change_screen_size():
	print_debug("tentei")
	if is_fullscreen:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)


# Disquetes
var disquete_number_max = {"verde":2,"magenta":2,"azul":2,"amarelo":1,"vermelho":1}
var disquetes_coletados = {"verde":0,"magenta":0,"azul":0,"amarelo":0,"vermelho":0}
var recorde_fase_disquete = {"verde":0,"magenta":0,"azul":0,"amarelo":0,"vermelho":0}

signal item_coletado

# Fitas
var fita_number_max = {"verde":4,"magenta":7,"azul":6,"amarelo":1,"vermelho":1}
var fitas_coletados = {"verde":0,"magenta":0,"azul":0,"amarelo":0,"vermelho":0}
var recorde_fase_fita = {"verde":0,"magenta":0,"azul":0,"amarelo":0,"vermelho":0}

#Tempo da fase
var tempo_fase = {"verde":0,"magenta":0,"azul":0,"amarelo":0,"vermelho":0}
var recorde_tempo_fase = {"verde":60000,"magenta":60000,"azul":60000,"amarelo":60000,"vermelho":60000}
var time_elapsed_string = {"verde":"--:--","magenta":"--:--","azul":"--:--","amarelo":"--:--","vermelho":"--:--"}

func Update_recordes(color_check):
	if recorde_fase_disquete[color_check] < disquetes_coletados[color_check]:
		recorde_fase_disquete[color_check] = disquetes_coletados[color_check]
		print_debug(str(recorde_fase_disquete[color_check]),"/", disquete_number_max[color_check])
	if recorde_fase_fita[color_check] < fitas_coletados[color_check]:
		recorde_fase_fita[color_check] = fitas_coletados[color_check]
		print_debug(str(recorde_fase_fita[color_check]),"/", fita_number_max[color_check])
	if recorde_tempo_fase[color_check] > tempo_fase[color_check]:
		recorde_tempo_fase[color_check] = tempo_fase[color_check]
		print_debug(time_to_string(recorde_tempo_fase[color_check],color_check))

func time_to_string(tempo,color_test):
	var seconds_elapsed = floori(tempo)
	var minutes = floori(seconds_elapsed/60.0)
	var seconds = seconds_elapsed % 60
	time_elapsed_string[color_test] = "%02d:%02d" % [minutes,seconds]
	return time_elapsed_string[color_test]
