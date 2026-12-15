extends State
class_name Heal

@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer

@export var heal_amount: int
@export var heal_speed:float
@export var heal_bar_max:int
@export var hurtbox:HurtBox
@export var particles: CPUParticles2D

var player:Player
var heal_bar:int
var heal_time:float

func _ready() -> void:
	super()
	player = target
	heal_bar = heal_bar_max
	PlayerManager.recovery_heal.connect(recovery_heal)
	PlayerManager.heal_update_signal.emit(heal_bar_max)
	PlayerManager.update_maximum.emit()

func Enter():
	player.velocity *= 0
	player.animation_player.play("heal")
	heal_time = heal_speed
	
func Update(delta: float):
	charge_heal(delta)
	if Input.is_action_just_released("action"):
		end_heal()
	if !player.is_on_floor():
		player.velocity += player.get_gravity() * delta
	
	
	
func charge_heal(delta):
	heal_time -= delta
	if heal_time <= 0 and heal_bar > 0:
		particles.emitting = true
		if hurtbox.life == hurtbox.max_life:
			return
		heal_bar -= heal_amount
		PlayerManager.heal_update_signal.emit(heal_bar)
		audio_stream_player.play()
		hurtbox.give_heal(heal_amount)
		heal_time = heal_speed
		
func end_heal():
	if !player.is_on_floor():
		Transitioned.emit(self,"fall")
	if player.velocity.is_zero_approx():
		Transitioned.emit(self,"idle")
	else:
		Transitioned.emit(self,"walk")

func Exit():
	player.animation_player.play("idle")

func recovery_heal(number):
	if heal_bar + number >= heal_bar_max:
		heal_bar = heal_bar_max
	else:
		heal_bar += number
		
	PlayerManager.heal_update_signal.emit(heal_bar)
