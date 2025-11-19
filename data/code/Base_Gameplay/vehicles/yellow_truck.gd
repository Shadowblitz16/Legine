extends Base_Mob
class_name Cars
export var moving_car = true
export var speed_multiplier = 1.00
var target_rotation = rotation.y
var current_rotation = rotation.y
var rotation_speed = 9000
var crazy_car = false
var taxi_ai = false
var default_speed_while_turning = 512 #Do not change this or bad things happen.
export var default_max_speed = 768
var acceleration = 16*speed_multiplier*8
var first_contact = false #If the car touches a waypoint for the first time.
var emergency_acceleration_multiplier = 8
var deacceleration_multiplier = max_speed*0.015625*2*emergency_acceleration_multiplier
var max_rotational_speed = 64*speed_multiplier
var _model_default_rot = Vector3()
var target_model_rot = Vector3()
var turning_left = false
var turning_right = false
var car_light = null
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	max_speed = 512*speed_multiplier
	car_light = get_node_or_null("lights")
	gravity = default_gravity*8
	max_speed = default_max_speed
#	$"/root/MultiplayerGlobals".liberation
#	target_rotation = get_rotation_degrees().y
	if rotation_speed > 0.00:
		rotation_speed = speed/8
	current_rotation = get_rotation_degrees().y
	target_rotation = get_rotation_degrees().y
	mob_type = "car"
	power = 16
	team = 99
	default_speed = 512*speed_multiplier
	speed = default_speed
	_model = $yellow_truck_mesh
	_model_default_rot = Vector3(_model.get_rotation_degrees())
	target_model_rot = Vector3(_model.get_rotation_degrees())
	$damage_player.team = team
	$damage_player.power = 12
	$damage_player.mob_type = mob_type
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	
	
	
	if not car_light == null:
		if $"/root/MultiplayerGlobals".lamp_power == true:
			car_light.set_visible(true)
		
		if $"/root/MultiplayerGlobals".lamp_power == false:
			car_light.set_visible(false)
		
	
	if speed > max_speed:
		speed -=acceleration*deacceleration_multiplier*delta
		target_model_rot.x = 125.00
		
	
	if speed < max_speed:
		target_model_rot.x = _model_default_rot.x
		speed +=acceleration*delta
		
#		if speed > max_speed:
#			speed = max_speed
	
	if crazy_car == true:
		if hp < 1:
			explode()
		
#		print("Program this to Chase a player later on.")
	
	if rotation_speed > 0.00:
		rotation_speed = speed/8
	
	set_rotation_degrees(Vector3(0,current_rotation,0))
	
	
	if turning_left == true:
		if current_rotation < target_rotation:
			current_rotation +=rotation_speed*delta
		
		if current_rotation > target_rotation:
			current_rotation = target_rotation
			
	if turning_right == true:
		if current_rotation > target_rotation:
			current_rotation -=rotation_speed*delta
		
		if current_rotation < -target_rotation:
			current_rotation = target_rotation
		
		
		
	pass
	_model.set_rotation_degrees(lerp(_model_default_rot,target_model_rot,0.5*delta))

func explode():
	var b = destroyed.instance()
	b.start(self.get_global_transform())
	b.team = team
	b.damage_area = false
	b.def_xscale = explode_size
	b.def_yscale = explode_size
	b.def_zscale = explode_size
	b.x_speed = explosion_speed
	b.y_speed = explosion_speed
	b.z_speed = explosion_speed
	b.translate(explosion_adjust)
	get_tree().get_root().add_child(b)
	queue_free()
	pass




func _on_turn_and_car_checker_area_entered(area):
	deacceleration_multiplier = max_speed*0.015625*speed_multiplier*0.2
#	print("Car ray has detected a turn")
	max_speed = default_speed_while_turning
#	speed = default_speed_while_turning
	first_contact = true
	pass # Replace with function body.


func _on_turn_and_car_checker_area_exited(area):
	deacceleration_multiplier = max_speed*0.015625*speed_multiplier*0.2
	max_speed = default_max_speed
#	print("Car ray has left the turn")
