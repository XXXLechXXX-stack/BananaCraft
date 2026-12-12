extends Button

@export var rfpsmin: int = 20
@export var rfpsmax: int = 180
@export var fpsdef: int = 60 # тип это дефолтный ФПС если другого засейвленного нет
@export var fpscount: Label = null

var rng = RandomNumberGenerator.new()

func _ready() -> void:
	Engine.max_fps = fpsdef # TODO: исправить временные костыли, сделать так чтоб из засейвленного в будущем бралось, если же нет, то дефолт
	self.pressed.connect(_random_fps)

func _random_fps() -> void:
	var rfps = rng.randi_range(rfpsmin, rfpsmax)
	fpscount.text = str(rfps)
	Engine.max_fps = rfps


# Copyright xiscariliE 2512 * You Have No Rights
