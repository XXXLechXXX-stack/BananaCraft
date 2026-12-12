extends Button

@export var rsenmin: float = 0.001
@export var rsenmax: float = 0.1
@export var sendef: float = 0.003
@export var sencount: Label = null
@onready var camerarig = $"../../../../CameraRig"
var rng = RandomNumberGenerator.new()

func _ready() -> void:
	self.pressed.connect(_random_sens)
	sendef = camerarig.mouse_sensitivity
	sencount.text = str(sendef)

func _round_to_dec(num, digit):
	return round(num * pow(10.0, digit)) / pow(10.0, digit)

func _random_sens() -> void:
	var rfps = _round_to_dec(rng.randf_range(rsenmin, rsenmax), 3)
	sencount.text = str(rfps)
	camerarig.mouse_sensitivity = rfps

# Copyright xiscariliE 2667 * You Have No Rights
