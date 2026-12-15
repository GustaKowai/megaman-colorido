extends Window
@onready var main_section: TextureRect = $Main_section
@onready var options_menu: TextureRect = $Options_menu
@onready var check_box: CheckBox = $Options_menu/CheckBox
@onready var check_box_2: CheckBox = $Options_menu/CheckBox2
@onready var resume_button: TextureButton = $Main_section/resume_button
@onready var back_button: TextureButton = $Options_menu/MarginContainer/VBoxContainer/back_button
@onready var texture_rect: TextureRect = $Options_menu/TextureRect


@export var button_normal:Array[Texture2D]
@export var button_pressed:Array[Texture2D]
@export var main_section_colors:Array[Texture2D]
@export var options_colors:Array[Texture2D]

func _ready() -> void:
	texture_rect.visible = false
	PlayerManager.change_UI_color.connect(change_buttons_color)
	PlayerManager.change_UI_color.connect(change_main_color)
	resume_button.grab_focus()
	if DisplayServer.WINDOW_MODE_FULLSCREEN || DisplayServer.WINDOW_MODE_EXCLUSIVE_FULLSCREEN:
		#check_box.toggle_mode = true
		check_box.button_pressed = true
	if DisplayServer.WINDOW_MODE_WINDOWED: 
		#check_box.toggle_mode = false
		check_box.button_pressed = false
	check_box_2.button_pressed = GameManager.pulo_controlavel
	
func _on_resume_button_pressed() -> void:
	get_tree().paused = false
	visible = false


func _on_options_button_pressed() -> void:
	options_menu.visible = true
	back_button.grab_focus()
	main_section.visible = false


func _on_level_selection_button_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://fases/main_scene.tscn")


func _on_main_menu_button_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://UI/Menu/Orchestrator.tscn")


func _on_back_button_pressed() -> void:
	options_menu.visible = false
	main_section.visible = true
	resume_button.grab_focus()

func _on_check_box_toggled(toggled_on: bool) -> void:
	GameManager.is_fullscreen = toggled_on
	if toggled_on:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)


func _on_check_box_2_toggled(toggled_on: bool) -> void:
	GameManager.pulo_controlavel = toggled_on

func change_buttons_color(color:String, node = get_tree().root):
	if node is TextureButton:
			change_color(color,node)
	for childNode in node.get_children():
		change_buttons_color(color,childNode)



func change_color(color:String,node:TextureButton):
	var color_number:int
	match color:
		"green":
			color_number = 0
		"magent":
			color_number = 1
		"blue":
			color_number = 2
		"yellow":
			color_number = 3
		_:
			color_number = 4
	node.texture_normal = button_normal[color_number]
	node.texture_pressed = button_pressed[color_number]

func change_main_color(color):
	var color_number:int
	match color:
		"green":
			color_number = 0
		"magent":
			color_number = 1
		"blue":
			color_number = 2
		"yellow":
			color_number = 3
		_:
			color_number = 4
	main_section.texture = main_section_colors[color_number]
	options_menu.texture = options_colors[color_number]
