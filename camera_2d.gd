extends Camera2D

@onready var player = get_parent()

@export var DEAD_ZONE = 200

#func _input(event: InputEvent) -> void:
	#if event is InputEventMouseMotion:
		#var _target = event.position - get_viewport().size * 0.5
		#if _target.length() < DEAD_ZONE:
			#if player.velocity.x < 200 && player.velocity.x > -200:
				#self.position_smoothing_enabled = true
				#self.position_smoothing_speed = 5
			#else:
				#self.position_smoothing_enabled = false
			#self.position = Vector2(0,0)
		#else:
			#if player.velocity.x < 200 && player.velocity.x > -200:
				#self.position_smoothing_enabled = true
				#self.position_smoothing_speed = 10
			#else:
				#self.position_smoothing_enabled = false
			#self.position = _target.normalized() * (_target.length() - DEAD_ZONE) * 0.5
			
func _physics_process(delta) -> void:
	var _target = get_global_mouse_position() - player.global_position #
	if _target.length() < DEAD_ZONE:
		self.position_smoothing_speed = 10
		self.position = Vector2(0,0)
	else:		
		self.position_smoothing_speed = 32
		self.position = _target.normalized() * (_target.length() - DEAD_ZONE) * 0.5
