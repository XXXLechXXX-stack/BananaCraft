extends RigidBody3D

# Сила обычной ходьбы
@export var walk_force: float = 20.0
# Сила ускорения при беге (Shift)
@export var sprint_force: float = 45.0
# Сила прыжка
@export var jump_impulse: float = 20.0
# Ссылка на узел камеры, чтобы знать, куда она смотрит
@export var camera_rig: Node3D

# Ссылка на луч проверки земли
@onready var ground_ray: RayCast3D = $RayCast3D

func _physics_process(_delta: float) -> void:
	# Получаем вектор ввода от клавиш WASD
	var input_dir: Vector2 = Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	
	# Если камера назначена, считаем направление относительно её поворота
	var direction: Vector3 = Vector3.ZERO
	if camera_rig:
		# Берём векторы «вперёд» и «вправо» от нашей камеры (игнорируя наклон вверх/вниз)
		var cam_basis: Basis = camera_rig.global_transform.basis
		var forward: Vector3 = cam_basis.z
		var right: Vector3 = cam_basis.x
		
		forward.y = 0.0
		right.y = 0.0
		
		direction = (forward.normalized() * input_dir.y + right.normalized() * input_dir.x).normalized()
	else:
		direction = Vector3(input_dir.x, 0.0, input_dir.y).normalized()
	
	# Выбираем силу толкания: бег при зажатом Shift или обычная ходьба
	var current_force: float = sprint_force if Input.is_action_pressed("sprint") else walk_force
	
	# Толкаем сферу в вычисленном направлении
	if direction != Vector3.ZERO:
		apply_central_force(direction * current_force)
		
	# Прыжок на Пробел, только если луч касается платформы
	if Input.is_action_just_pressed("jump") and ground_ray.is_colliding():
		apply_central_impulse(Vector3.UP * jump_impulse)
