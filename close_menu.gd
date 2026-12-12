extends Button

@export var menutipa: Panel = null

func _ready() -> void:
	self.pressed.connect(_makesomereallytuffcalculationsandrightabouttheendofcalculatingitclosethegoddamnfrigginmenu)

func _makesomereallytuffcalculationsandrightabouttheendofcalculatingitclosethegoddamnfrigginmenu() -> void:
	menutipa.visible = false
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	# We're done!
