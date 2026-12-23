extends CharacterBody2D

#Variables Seteables
@export var speed: float
@export var jump_speed: float
@export var gravity: float
@export var coyote_time: float
@export var jump_buffer_time: float
@export var corner_correction_amount: float

#Variables
var is_facing_right = true
var coyote_timer = 0.0
var jump_buffer_timer = 0.0

#Nodo de animación
@onready var animated_player: AnimatedSprite2D = $AnimatedPlayer
@onready var player: CharacterBody2D = $"."
@onready var ray_cast_left: RayCast2D = $RayCastLeft
@onready var ray_cast_right: RayCast2D = $RayCastRight

func _physics_process(delta: float) -> void:
	jump(delta)
	movement()
	player_animations()
	flip_player()

func movement():
	var input_axis = Input.get_axis("left", "right")
	velocity.x = input_axis * speed
	move_and_slide()

func jump(delta):
	if Input.is_action_just_pressed("up"):
		jump_buffer_timer = jump_buffer_time
	
	if is_on_floor():
		coyote_timer = coyote_time
	else:
		coyote_timer -= delta
	
	if jump_buffer_timer > 0 && (is_on_floor() || coyote_timer > 0):
		velocity.y = -jump_speed
		coyote_timer = 0.0
		jump_buffer_timer = 0.0
	
	if jump_buffer_timer > 0:
		jump_buffer_timer -= delta
	
	if !is_on_floor():
		velocity.y += gravity * delta
		correct_corner()

func flip_player():
	if (is_facing_right && velocity.x < 0) || (!is_facing_right && velocity.x > 0):
		scale.x *= -1
		is_facing_right = !is_facing_right

func correct_corner():
	if is_on_wall(): #En caso de que exisa una pared
		return
	if ray_cast_left.is_colliding() && !ray_cast_right.is_colliding():
		position.x += corner_correction_amount
	elif ray_cast_right.is_colliding() && !ray_cast_left.is_colliding():
		position.x -= corner_correction_amount

func player_animations():
	if !is_on_floor():
		if velocity.y < 0:
			animated_player.play("jump")
		else:
			animated_player.play("fall")
		return
		
	if velocity.x != 0:
		animated_player.play("run")
	else:
		animated_player.play("idle")
