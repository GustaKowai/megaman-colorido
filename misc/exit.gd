extends Area2D
signal exit_level
@export var level_number:int
@export_enum("verde","magenta","azul","amarelo","vermelho") var disquete_color_check:String
@onready var portal: AnimatedSprite2D = $portal
@onready var particulas: CPUParticles2D = $particulas

var power_to_check:bool = false:
	set(value):
		if value == true:
			open_portal()
		power_to_check = value

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	PlayerManager.new_power.connect(check_if_open)
	check_if_open()
	particulas.emitting = power_to_check
	particles_color()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		if not power_to_check:
			return
		if disquete_color_check:
			GameManager.Update_recordes(disquete_color_check)
		exit_level.emit(body,level_number)

func check_if_open():
	match disquete_color_check:
		"verde":
			power_to_check = PlayerManager.green_power
		"magenta":
			power_to_check = PlayerManager.magent_power
		"azul":
			power_to_check = PlayerManager.blue_power
		"amarelo":
			power_to_check = PlayerManager.yellow_power
		"vermelho":
			power_to_check = true
		_:
			match level_number:
				1:
					power_to_check = true
				2:
					power_to_check = PlayerManager.green_power
				3:
					power_to_check = PlayerManager.magent_power
				4:
					power_to_check = PlayerManager.blue_power
				5:
					power_to_check = PlayerManager.yellow_power
				_:
					pass

func open_portal():
	particulas.emitting = true
	if disquete_color_check:
		portal.play(disquete_color_check)
	else:
		match level_number:
			1:
				portal.play("verde")
			2:
				portal.play("magenta")
			3:
				portal.play("azul")
			4:
				portal.play("amarelo")
			5:
				portal.play("vermelho")
			_:
				pass
func particles_color():
	match disquete_color_check:
		"verde":
			particulas.color = Color(0.0, 1.825, 0.0, 1.0)
		"magenta":
			particulas.color = Color(1.825, 0.0, 1.231, 1.0)
		"azul":
			particulas.color = Color(0.0, 1.643, 1.825, 1.0)
		"amarelo":
			particulas.color = Color(1.825, 1.769, 0.0, 1.0)
		"vermelho":
			particulas.color = Color(1.825, 0.0, 0.0, 1.0)
		_:
			match level_number:
				1:
					particulas.color = Color(0.0, 1.825, 0.0, 1.0)
				2:
					particulas.color = Color(1.825, 0.0, 1.231, 1.0)
				3:
					particulas.color = Color(0.0, 1.643, 1.825, 1.0)
				4:
					particulas.color = Color(1.825, 1.769, 0.0, 1.0)
				5:
					particulas.color = Color(1.825, 0.0, 0.0, 1.0)
				_:
					particulas.color = Color()
