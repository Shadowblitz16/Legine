extends KinematicBody
class_name Base_Mob

#Movement True/False
var up = 0
var down = 0
var left = 0
var right = 0
var jump := 0
var ledge_grab = false
var is_jumping
var current_area = "Null" #used for changing areas mid game in free roam zones
var my_player_number = -1 #Should not be altered, is here for compatibility with old maps.
var map_change = 0
var character = "null"
var use_door = false
var air_speed = 0
var car_direction = Vector3(1,0,0) #Only used for car mobs in places like downtown.
var oncoming_damage = 0
var target_position = Vector3()
var target = null
var previous_target = null
var new_transform = Vector3()
var target_pos = Vector3()
var current_pos = Vector3()
var look_direction = Vector3()
var wee
var default_turn_speed = 0.8
var turn_speed = 0.8 #used for lerp_angle rotation on enemies do not set above 1.0 

#or below 0.1

#Weapons and Special Weapons
var can_swap = false
var swap_weapon = 0
var max_special_weapon_energy = 20
var special_weapon_energy = max_special_weapon_energy 
var special_weapon = 1 #0 = kick, 1 = splash mine, 2 = shield arm, 3 = shining laser.
var buster_weapon = 0
var splash_mine_node = load("res://data/Assets/MML1/special_weapons/splash_mine.tscn")
var splash_mine_instance = null
var shield_instance = null

#enemies and NPC's can also use this.
#Axis 1
var x_axis_strength = 0.00
var y_axis_strength = 0.00

#Axis 2
var x_axis_strength2 = 0.00
var y_axis_strength2 = 0.00



#End Movement True/False

#Mob Type/IDs
var mob_type = "null"
var mob_id = null
#End Type/IDs


export var default_team = 0
var team = default_team


#Begin Base Movement Variables
var fall_timer = 0
var default_turn_timer = 1
var turn_timer = default_turn_timer
var default_turn_wait_timer = 4
var turn_wait_timer = default_turn_wait_timer
export var default_gravity := 25.0
var gravity := 25.0
export var jump_strength := 18  #Jump Spring Height is 19.00 Default Jump is 13.00
var default_speed := 5.0

var speed := 6.10
export var max_speed := 6.10

var zspeed := 6.10
var zmax_speed := 6.10
var allowed_slope_angle = 30
var default_allowed_slope_angle = 30


var zaccel := 1.00
var xaccel := 1.00
var default_accel = 8.00
var accel = 8.00
var air_accel = 4.00
var default_air_accel = 4.00
var _velocity := Vector3.ZERO
var _snap_vector := Vector3.DOWN
var wait = 0 #The mob cannot move while wait is true.
var _SpringArm = null
var inside_ruin = false
var following = false
#End Base Movement Variables

#3D Model for this mob.
var _model = null


#Begin Combat Mechanics
export var cause_leak = false
export var cause_healing = false
export var cause_fire = false
export var cause_ice = false
export var cause_electric = false

var leak = false
var healing = false
var fire = false
var ice = false
var electric = false
var check_status_timer = 0.075

#Abilities
var mech_survivor = false
var mech_repairer = false
var ledge_grab_check = false

var respawn_allowed = true
var buster_shot = null
var gametype = "MML"
var default_knockback_strength = 1.25
var knockback_strength = default_knockback_strength #Multiplier for knockback, higher means thrown farther.
var state = "null"
var state2 = "null"
export var my_group_number = 0
var default_knockback_defense = 4
var default_knockback_armor = 1
var knockback_armor = default_knockback_armor #Mainly used for MML2 but can be used for any game, works like armor
#does in that knockback defense reductions are multiplied by knockback armor.
#So if you take knockback damage and your knockback armor is 0.25 you lose 75%
#less knockback defense.
var knockback_defense = default_knockback_defense #How many hits before you get knocked down, always goes to -99 
#after reaching 0
#Mob stats
export var armor = 1 #Damage calculations multiply by armor so a armor level of 0.75 is 25% less damage rounded down.
export var maxhp = 128 #Max Health
var hp = maxhp  #Current Health.
var is_armored = 0 #Basically hyper armor, this is number of hits before a stun occurs.
export var power = 7 #Attack power of the mob, based on buster stats but can be bigger than them.
export var ranged = 7 #How far a bullet can go before it is removed.
export var rapid = 7 #How fast the mob can shoot if using a ranged attack.
export var energy = 99 #How long before the mob has to stop attacking to recharge.
var destroyed = load("res://data/code/Base_Gameplay/Base_Entities/small_explosion.tscn")
export var explode_size = 5
export var explosion_speed = 10
export var explosion_adjust = Vector3(0,1,0)
#End Combat Mechanics

#Begin Gamemode Mechanics
var p1 = 0
var p2 = 1
var p3 = 2
var p4 = 3
var pad_number = 0
var p_text = "_p1" #used for changing controls based on player number.
#End Gamemode Mechanics



#Camera Variables for class player
var turn_camera = false
var cam = null
var default_cam_rotation = Vector3(0,180,0)
var default_cam_translation = Vector3(0,1,-5.50)
export var default_scale = Vector3(1,1,1)
var cam_translation = Vector3()
var cam_rotation = Vector3()
var default_z_length = -1
var z_length = -1
var ai_mode2 = 0
var ledge_fall_check = false
var J = 0
var movement_retention = Vector3()
var reversal = false
var movement_wait = 0
#End Camera Variables

# ^Only Needed for the base_player class, but is better kept in base mob for added functionality for mods. ^
#End Base Player Variables


var up_action = false
var down_action = false
var left_action = false
var right_action = false
# Called when the node enters the scene tree for the first time.
func _ready():
	
	$"/root/Cleanup".connect("freeing_orphans", self, "_free_if_orphaned")
	
	if mob_type == "enemy" or mob_type == "car":
		if mob_type == "enemy" and my_group_number > 0:
			$"/root/Groups".Parties[1].append(self)
			add_to_group($"/root/Groups".Enemies)
		
		randomize()
		
	
	if mob_type == "player":
		
		if p1 == 0:
			pad_number = 0
			
		if p2 == 1:
			pad_number = 1
			
		if p3 == 2:
			pad_number = 2
			
		if p4 == 3:
			pad_number = 3
		
		
		turn_camera = true #Default Camera Control, set to false to enable mouse turning.
		cam = preload("res://data/code/Base_Gameplay/Base_Player/SpringArm.tscn")
		var cam_instance = cam.instance()
		add_child(cam_instance)
		_SpringArm = $SpringArm
		_model = $model
#		print(_SpringArm.name)
#		cam_rotation = _SpringArm.rotation
		
		
		
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):

	var move_direction := Vector3.ZERO
	
	
	if mob_type == "player" and not _SpringArm == null:
		if wait == 0 and movement_wait == 0 and is_network_master():
			if ledge_grab_check == false:
				move_direction.x = Input.get_action_strength("right"+p_text) - Input.get_action_strength("left"+p_text)
				move_direction.z = Input.get_action_strength("down"+p_text) - Input.get_action_strength("up"+p_text)
				speed+=accel*4*delta
#				print(move_direction)
				
#				if is_on_floor():
#					speed+=accel*delta
#
#				if not is_on_floor():
#					speed+=air_accel*delta
				
				if p1 == 0:
					p_text = "_p1"
					
				if p2 == 1:
					p_text = "_p2"
		
		if $"/root/MultiplayerGlobals".freeze_timer < 0.01:
			if not state == "hit" and not state == "knockback" and not state == "recover" and not state == "KO":
				movement_wait = 0
		
		if $"/root/MultiplayerGlobals".freeze_timer > 0.00:
			movement_wait = 1
		
		
		move_direction = move_direction.rotated(Vector3.UP,_SpringArm.rotation.y).normalized()
		
		
		_velocity.x = move_direction.x * speed
		_velocity.z = move_direction.z * speed
		air_speed = speed
		
		
		_velocity.y -= gravity * delta
		
		
			
				
				
				
				
		if speed > max_speed:
			speed = max_speed
			
		if air_speed < -max_speed:
			air_speed = -max_speed
			
				
		if speed < 0:
			speed = 0.00
			
		if zspeed > zmax_speed:
			zspeed = zmax_speed
				
		if zspeed < -zmax_speed:
			zspeed = -zmax_speed
	
	
	
	
	var just_landed := is_on_floor() and _snap_vector == Vector3.ZERO
	
	#Jumping
		#Player
	if mob_type == "player":
		
		if not is_on_floor():
			gravity = default_gravity
			fall_timer+=1*delta
			if ledge_grab_check == true:
				fall_timer = 0
			
			if fall_timer > 15:
				hp = -9999
		
		if Input.is_action_pressed("jump"+p_text):
			J = 1
		
		if not state == "hit" and not state == "knockback" and not state == "recover" and not state == "KO" and wait == 0 and movement_wait == 0:
			is_jumping = is_on_floor() and Input.is_action_just_pressed("jump"+p_text)
				
			if not is_on_floor():
				if ledge_fall_check == false and J == 0:
					if _velocity.y < 0.01 and state == "null":
						_velocity.y = 2
						ledge_fall_check = true
					
				
			if is_on_floor():
				J = 0
				ledge_fall_check = false
				_velocity.y = 0.00
				gravity = 0.00
					
				
			
		
		if is_jumping:
			_velocity.y = jump_strength
			_snap_vector = Vector3.ZERO
		elif just_landed:
			_snap_vector = Vector3.DOWN
#			ledge_fall_check = false
		
		if Input.is_action_just_released("jump"+p_text):
			if _velocity.y > 0.01:
				_velocity.y = -0.01
		
		
		if is_on_floor() and is_network_master():
			fall_timer = 0
			_velocity = move_and_slide_with_snap(_velocity,_snap_vector,Vector3.UP,true,4,deg2rad(allowed_slope_angle),false)
		
		if not is_on_floor() or not is_network_master():
			move_and_slide(_velocity,Vector3.UP,true,4,deg2rad(allowed_slope_angle),false)
		
#		print(is_on_floor())
		
		#Enemy
	if mob_type == "enemy":
		
		if is_on_floor() == false:
			fall_timer+=1*delta
			if fall_timer > 11:
				hp = -9999
		
		
		if turn_wait_timer > 0.00:
			turn_wait_timer-=1*delta
		
		if turn_timer > 0.00:
			turn_timer-=1*delta
		
		if turn_timer < 0.01:
			left = 0
			right = 0
			turn_timer = default_turn_timer
		
		if left == 1:
			rotate_y(-turn_speed)
			right = 0
		
		if right == 1:
			rotate_y(turn_speed)
			left = 0
		
#		if Input.is_action_just_pressed("ai_test_jump"):
#			jump = 1
#
#		if Input.is_action_just_released("ai_test_jump"):
#			jump = 0
			
#		if wait == 0:
#			move_direction.x = Input.get_action_strength("right") - Input.get_action_strength("left")
#			move_direction.z = Input.get_action_strength("down") - Input.get_action_strength("up")
		
		if is_on_floor() and up == 1:
			fall_timer = 0
			_velocity = transform.basis.z * delta * speed
		
		if not is_on_floor():
			_velocity.y -= gravity * delta
			_velocity += transform.basis.z * delta * speed*0.01
		
		var is_jumping := is_on_floor() and jump
		if is_jumping:
			_velocity.y = jump_strength*4
			_snap_vector = Vector3.ZERO
		elif just_landed:
			_snap_vector = Vector3.DOWN
		_velocity = move_and_slide_with_snap(_velocity,_snap_vector,Vector3.UP,true)
		#End Jumping
	
	if not mob_type == "car" and not mob_type == "enemy":
		if _velocity.length() > 0.9 and ledge_grab == false and is_on_floor() and not state == "knockback2" and not state == "recover":
			look_direction = Vector2(_velocity.z, _velocity.x)
			_model.rotation.y = look_direction.angle()
		
			
	
	if mob_type == "car":
		#Cars only need one directioon just rotate them to turn.
		_velocity = transform.basis.z * delta * speed
		_velocity.y -= gravity * delta
		_velocity = move_and_slide_with_snap(_velocity,_snap_vector,Vector3.UP,true,4,deg2rad(45))
		if is_on_floor():
			fall_timer = 0
			var car_normal = get_floor_normal()
			if _velocity.y > 0.01:
				rotation.x = -car_normal.z
				if not _model == null:
					_model.set_translation(Vector3(0,-0.5,0))

			if _velocity.y < 0.00:
				rotation.x = car_normal.z
				if not _model == null:
					_model.set_translation(Vector3(0,-0.5,0))
#
#			if _velocity.y == 0.00:
#				_model.set_translation(Vector3(0,0,0))
			
		
	
	
	
	current_pos = self.get_global_transform().origin
	#Enemy Sight
	if not target == null:
#		print("GWUAGAAHAHA")
		target_pos = target.get_global_transform().origin
		
		
	
	
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if mob_type == "player":
		if p1 == 0:
			p_text = "_p1"
			
		if p2 == 1:
			p_text = "_p2"
			
		if p3 == 2:
			p_text = "_p3"
			
		if p4 == 3:
			p_text = "_p4"
		
			
		
		if Input.is_action_just_pressed("use_door"+p_text):
			if can_swap == true:
				if mob_type == "player":
					swap_special_weapon()
			use_door = true
		
		if Input.is_action_just_released("use_door"+p_text):
			use_door = false
				
	
	if mob_type == "player" and not _SpringArm == null:
		cam_translation = Vector3(translation.x,translation.y+1,translation.z)
		cam_rotation = rotation
		_SpringArm.translation.x = cam_translation.x
		_SpringArm.translation.y = cam_translation.y
		_SpringArm.translation.z = cam_translation.z
		pass
	pass

func follow(delta):
	following = true
	#Unfair follow function
	if target == null:
		print("No target set, cannot follow.")
	
	if mob_type == "enemy":
		look_at(target.get_global_transform().origin,Vector3.UP)
		self.rotate_object_local(Vector3.UP, PI)
		rotation.x = 0
		rotation.z = 0
		
		pass
	pass

func follow2(delta):
	following = true
#	global_transform.basis = global_transform.basis.slerp(global_transform.looking_at(target.global_transform.origin, Vector3.UP).basis, delta * 0.75)
	if not target == null:
		var target_position = target.get_global_transform().origin
		var new_transform = transform.looking_at(target_position, Vector3.UP)
		scale = default_scale
		transform  = transform.interpolate_with(new_transform, turn_speed)
		rotation.z = 0
		rotation.x = 0


func roam():
	up = 1
	if randi() % 20 >= 19 and turn_wait_timer < 0.01:
		print("turning_left")
		left = 1
		right = 0
		turn_wait_timer = default_turn_wait_timer
	
	if randi() % 20 >= 19 and turn_wait_timer < 0.01:
		print("turning_right")
		left = 0
		right = 1
		turn_wait_timer = default_turn_wait_timer
		
		pass
	pass

func swap_special_weapon():
	special_weapon = swap_weapon
	special_weapon_energy = max_special_weapon_energy
	
	
	pass

func _free_if_orphaned():
	print("removing mobs...")
	queue_free()

func _remove_me():
	print("removing mobs...")
	queue_free()



