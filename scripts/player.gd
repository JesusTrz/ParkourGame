extends CharacterBody2D

#Variables
var is_facing_right = true
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

#Variables Seteables
@export var speed: float
@export var jump_speed: float
# @export var gravity: float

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
	if Input.is_action_just_pressed("up") && is_on_floor():
		velocity.y = -jump_speed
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
