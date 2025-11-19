extends KinematicBody
class_name Vehicles
export var follow_waypoints = false
export var start_timer = 15
var default_start_timer = start_timer
export var current_waypoint = 0 #This is an array so it always starts at 0 or -1 depending on your setup
var target = null
var target_position = Vector3()
var default_scale = Vector3(0.75,0.75,0.75)
export var interpolation_speed = 0.01
export var max_speed = -1024
var speed = 0
var stop = false
var _velocity = Vector3()
var allowed_slope_angle = 0
export var accel = 16
var parent = null
var spawn_location = Vector3()
var hp = 512
var armor = 1.00 #Damage is multiplied by this value, decrease it for less increase it for more.
var team = -99
var respawn_timer = 60
var previous_hp = hp
export var start_waypoint = 0
export var id = 0
export var trigger_lol = false
export var sink_speed = 0.05 #This is a multiplier so increase it to speed up, decrease it to slow down
# Called when the node enters the scene tree for the first time.
export var ruin = false
var ruin_scale = Vector3(1,1,1)

func _ready():
	if ruin == false:
		$fire_particles.set_emitting(true)
	default_start_timer = start_timer
	spawn_location = get_global_transform().origin
	stop = true
	
	if ruin == true:
#		default_scale = Vector3(0.75,0.75,0.75)
		interpolation_speed = 0.0001
	
	
	
	pass # Replace with function body.


func _physics_process(delta):
	if ruin == false:
		scale = default_scale
		
	if ruin == true:
		scale = ruin_scale
	
	if ruin == false:
		if not hp == previous_hp:
			$hit_sfx.play()
			previous_hp = hp
		
	
	if follow_waypoints == true:
		$moving_platform_spatial/StaticBody.set_constant_linear_velocity(_velocity)
#		$moving_platform_spatial/StaticBody.set_constant_angular_velocity()
		
		if start_timer > 0.00:
			start_timer-=1*delta
		
		if start_timer < 0.01:
#			print("Stop is "+str(stop))
			stop = false
		
		if id < $"/root/MultiplayerGlobals".waypoint_id.size()+1:
			if current_waypoint < $"/root/MultiplayerGlobals".waypoint_id[id].size()+1:
				target = $"/root/MultiplayerGlobals".waypoint_id[id][current_waypoint]
				
		
		follow_waypoint(delta)


func follow_waypoint(delta):
	if hp < 1:
		print(respawn_timer)
		respawn_timer -=1*delta
		translate(Vector3(0,-accel*sink_speed*delta,0))
		if respawn_timer < 0.01:
			set_translation(Vector3(spawn_location.x,spawn_location.y-1,spawn_location.z))
			current_waypoint = start_waypoint
			respawn_timer = 60
			hp = 512
			start_timer = default_start_timer
			_velocity = Vector3(0,0,0)
			speed = 0.00
			stop = true
	
	if stop == true and ruin == false:
		if speed < 0.00:
			speed+=accel*4*delta
		
		if speed > 0.00:
			speed = 0.00
			
	if stop == true and ruin == true:
		if speed > 0.00:
			speed-=accel*4*delta
		
		if speed < 0.00:
			speed = 0.00
			
			
			
	if ruin == false:
		if speed > max_speed and stop == false:
			speed-=accel*0.50*delta
		
		if speed < max_speed:
			speed += accel*0.50*delta
			
			
	if ruin == true:
		if speed < max_speed and stop == false:
			speed+=accel*0.50*delta
		
		if speed > max_speed:
			speed -= accel*0.50*delta
			
	
	if not target == null and speed < 0.00 and ruin == false:
		_velocity = transform.basis.z * delta * speed
		move_and_slide(_velocity,Vector3.UP,true,4,deg2rad(allowed_slope_angle))
		var target_position = target.get_global_transform().origin
		var new_transform = transform.looking_at(target_position, Vector3.UP)
		scale = default_scale
		transform  = transform.interpolate_with(new_transform, interpolation_speed)
		rotation.z = 0
		rotation.x = 0
		
	if not target == null and speed > 0.00 and ruin == true:
		_velocity = transform.basis.z * delta * speed
		move_and_slide(_velocity,Vector3.UP,true,4,deg2rad(allowed_slope_angle))
		var target_position = target.get_global_transform().origin
		var new_transform = transform.looking_at(target_position, Vector3.UP)
		scale = ruin_scale
		transform = transform.interpolate_with(new_transform, interpolation_speed)
		pass











func _on_damage_player_body_entered(body):
	if ruin == false:
		if "trigger_lol_now" in body:
			body.trigger_lol_now = trigger_lol
			pass
	pass # Replace with function body.
