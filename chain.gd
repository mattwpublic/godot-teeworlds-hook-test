extends Node2D

@onready var links = $links
var grapple_direction := Vector2(0,0)
var tip := Vector2(0, 0)

@export  var GRAPPLE_SPEED = 25

var flying = false
var hooked = false

func shoot(dir: Vector2) -> void:
	grapple_direction = dir.normalized()
	flying = true
	tip = self.global_position
	
func release() -> void:
	flying = false
	hooked = false
	
func _process(delta: float) -> void:
	self.visible = flying or hooked
	if !self.visible:
		return
	var tip_location = to_local(tip)
	links.rotation = self.position.angle_to_point(tip_location) + deg_to_rad(90)
	$Tip.rotation = self.position.angle_to_point(tip_location) + deg_to_rad(90)
	links.position = tip_location
	links.region_rect.size.y = tip_location.length()
	
func _physics_process(delta: float) -> void:
	$Tip.global_position = tip
	if flying:
		if $Tip.move_and_collide(grapple_direction * GRAPPLE_SPEED):
			hooked = true
			flying = false
	tip = $Tip.global_position
