extends CharacterBody2D

const SPEED = 200.0

@onready var anim = get_node("AnimatedSprite2D")
var last_dir := "down"
var is_attacking := false

func _physics_process(delta: float) -> void:
	var input_vector = Vector2.ZERO

	# nếu đang attack thì không cho di chuyển
	if is_attacking:
		move_and_slide()
		return

	# ---- Nhận input di chuyển ----
	if Input.is_action_pressed("ui_right"):
		input_vector.x += 1
	if Input.is_action_pressed("ui_left"):
		input_vector.x -= 1
	if Input.is_action_pressed("ui_down"):
		input_vector.y += 1
	if Input.is_action_pressed("ui_up"):
		input_vector.y -= 1

	input_vector = input_vector.normalized()
	velocity = input_vector * SPEED
	move_and_slide()

	# ---- Animation di chuyển ----
	if input_vector == Vector2.ZERO:
		anim.play("idle_" + last_dir)
	else:
		if abs(input_vector.x) > abs(input_vector.y):
			if input_vector.x > 0:
				anim.play("walk_right")
				last_dir = "right"
			else:
				anim.play("walk_left")
				last_dir = "left"
		else:
			if input_vector.y > 0:
				anim.play("walk_down")
				last_dir = "down"
			else:
				anim.play("walk_up")
				last_dir = "up"

	# ---- Kiểm tra nút attack ----
	if Input.is_action_just_pressed("attack"):
		attack()

func attack():
	is_attacking = true
	anim.play("attack_" + last_dir)

	# khi animation attack xong thì reset lại
	anim.connect("animation_finished", Callable(self, "_on_attack_finished"), CONNECT_ONE_SHOT)

func _on_attack_finished():
	is_attacking = false
