extends CharacterBody2D

#HOOK TEST

@export var MOVE_SPEED = 500
@export var MAX_SPEED_AIR = 2000
@export var MAX_SPEED_GROUND = 1500
@export var GRAVITY = 30
@export var JUMP_FORCE= 800
@export var GRAPPLE_PULL = 100
@export var AIR_FRICTION = 0.95
@export var GROUND_FRICTION = 0.85
@export var AIR_ACCEL = 1
@export var GROUND_ACCEL = 1


var grapple_velocity := Vector2(0,0)
var can_double_jump = false

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.pressed:
			$Chain.shoot(event.position - get_viewport().size * 0.5)
		else:
			$Chain.release()

func _physics_process(delta) -> void:
	
	#gravity
	velocity.y += GRAVITY
	
	#get left/right input direction
	var horizontal_direction = Input.get_axis("left", "right") * MOVE_SPEED
	
	#grapple
	if $Chain.hooked:
		grapple_velocity = to_local($Chain.tip).normalized() * GRAPPLE_PULL
		if grapple_velocity.y > 0:
			grapple_velocity.y *= 0.55
		else:
			grapple_velocity.y *= 1.65
		if sign(grapple_velocity.x) != sign(horizontal_direction):
			grapple_velocity.x *= 0.7
	else:
		grapple_velocity = Vector2(0,0)
	velocity += grapple_velocity
	
	#jumping
	if Input.is_action_just_pressed("jump"):
		velocity.y -= JUMP_FORCE
		
	velocity.x += horizontal_direction
	move_and_collide(velocity)
	velocity.x -= horizontal_direction
		
	if velocity.x > 1000 || velocity.y > 1000:
		print(velocity.x)
		print(velocity.y)
