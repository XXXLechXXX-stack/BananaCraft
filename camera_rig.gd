extends Node3D

# Ссылка на нашу сферу, за которой нужно следить
@export var target: Node3D
# Чувствительность вращения мышкой
@export var mouse_sensitivity: float = 0.003
# Плавность следования за сферой
@export var follow_speed: float = 15.0
@export var escmenu: Panel = null

func _ready() -> void:
	# Прячем и фиксируем курсор мыши в центре экрана
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event: InputEvent) -> void:
	# Вращаем камеру при движении мыши
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.relative.x * mouse_sensitivity)
		$SpringArm3D.rotate_x(-event.relative.y * mouse_sensitivity)
		# Ограничиваем наклон вверх и вниз, чтобы камера не переворачивалась
		$SpringArm3D.rotation.x = clamp($SpringArm3D.rotation.x, deg_to_rad(-80), deg_to_rad(10))
	
	# Освобождаем курсор на кнопку Escape, чтобы закрыть игру
	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		escmenu.visible = true

func _physics_process(delta: float) -> void:
	# Плавно перемещаем центр камеры в координаты сферы
	if target:
		global_position = global_position.lerp(target.global_position, follow_speed * delta)
