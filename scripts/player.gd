extends CharacterBody2D

#Variables Seteables
@export var speed: float
@export var jump_speed: float
@export var gravity: float
@export var coyote_time: float
@export var jump_buffer_time: float

#Variables
var is_facing_right = true
#var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var coyote_timer = 0.0
var jump_buffer_timer = 0.0

#Nodo de animación
@onready var animated_player: AnimatedSprite2D = $AnimatedPlayer
@onready var player: CharacterBody2D = $"."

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
	if !is_on_floor():
		velocity.y += gravity * delta

func flip_player():
	if (is_facing_right && velocity.x < 0) || (!is_facing_right && velocity.x > 0):
		scale.x *= -1
		is_facing_right = !is_facing_right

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
