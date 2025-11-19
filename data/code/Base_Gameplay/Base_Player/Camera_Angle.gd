extends SpringArm
export var mouse_sensitivity := 0.05
export var turn_speed := 68
export var mouse := false
var parent = null
var ruin_enviroment = preload("res://data/Assets/native_resources/Ruin_lighting.tres")
var normal_enviroment = preload("res://data/Assets/native_resources/default_lighting.tres")
var classic_camera = false
var my_parent = null
var my_old_parent = null
var spring_arm_target = null
var spring_arm_target_pos = Vector3()
var left = false
var right = false
var move_cam = false
export var default_cam_length = 8
var camera_extension_length = 6
var reset_cam_timer = 5
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	randomize()
	rotate_y(randi()%360)
	spring_length = default_cam_length
	rotation_degrees.x = -5.847271
#	rotation_degrees.y = 146.350449
	set_as_toplevel(true)
	if mouse == true:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	parent = get_parent()
	
	if get_network_master() == 1:
		$Camera.set_current(true)
		pass
		
	if not get_network_master() == 1:
		$Camera.set_current(false)
		
	
	print("Spring's parent is "+str(parent))
	translate(Vector3(0,0,-2.25))
	pass # Replace with function body.


func _unhandled_input(event: InputEvent) -> void:
#	print(rotation_degrees.x)
#	print(rotation_degrees.y)
	if event is InputEventMouseMotion and mouse == true:
		rotation_degrees.x -= event.relative.y * mouse_sensitivity
		rotation_degrees.x = clamp(rotation_degrees.x,-90.0, 30.0)
		
		rotation_degrees.y -= event.relative.x * mouse_sensitivity
		rotation_degrees.y = wrapf(rotation_degrees.y, 0.0, 360.0)
		
	pass
	
func _process(delta):
	if move_cam == true:
		if spring_length < camera_extension_length:
			spring_length +=1*delta
		pass
		
	if move_cam == false:
		if spring_length > default_cam_length:
			spring_length -=1*delta
		pass
		
	if reset_cam_timer > 0.00:
		reset_cam_timer-=1*delta
		
	if reset_cam_timer < 0.01:
		move_cam = false
		reset_cam_timer = 5
		
	
	if parent.disable_camera == true:
		$Camera.set_current(false)
		
	if parent.disable_camera == false:
		$Camera.set_current(true)
	
	if not spring_arm_target == null and $"/root/MultiplayerGlobals".end_game == false:
		spring_arm_target_pos = spring_arm_target.get_global_transform().origin
		set_translation(Vector3(spring_arm_target_pos.x,spring_arm_target_pos.y+2,spring_arm_target_pos.z))
#		print(parent)
	
	if $"/root/MultiplayerGlobals".inside_ruin == false:
		$Camera/lighting.set_environment(normal_enviroment)
		
	if $"/root/MultiplayerGlobals".inside_ruin == true:
		$Camera/lighting.set_environment(ruin_enviroment)
	
	if parent.turn_camera == true:
		if parent.controlling_reaverbot == false:
			if Input.is_action_pressed("turn_left"+parent.p_text):
				rotation_degrees.y += turn_speed * delta
				rotation_degrees.y = wrapf(rotation_degrees.y, 0.0, 360.0)
				
			if Input.is_action_pressed("turn_right"+parent.p_text):
				rotation_degrees.y -= turn_speed * delta
				rotation_degrees.y = wrapf(rotation_degrees.y, 0.0, 360.0)
			
			
		if parent.controlling_reaverbot == true:
			rotation_degrees.y = spring_arm_target.get_rotation_degrees().y
			
			if right == false:
				if Input.is_action_pressed("turn_left"+parent.p_text) or Input.is_action_pressed("turn_left"+parent.p_text):
					left = true
					rotation_degrees.y += turn_speed * delta
					rotation_degrees.y = wrapf(rotation_degrees.y, 0.0, 360.0)
				
			if left == false:
				if Input.is_action_pressed("turn_right"+parent.p_text)  or Input.is_action_pressed("turn_right"+parent.p_text):
					right = true
					rotation_degrees.y -= turn_speed * delta
					rotation_degrees.y = wrapf(rotation_degrees.y, 0.0, 360.0)
				
			if Input.is_action_just_released("reaverbot_camera_right"+parent.p_text) or Input.is_action_just_released("turn_right"+parent.p_text):
				right = false
				
			if Input.is_action_just_released("reaverbot_camera_left"+parent.p_text)  or Input.is_action_just_released("turn_left"+parent.p_text):
				left = false
				
				
				
				
