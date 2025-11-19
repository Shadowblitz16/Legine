extends Base_Enemy_Mob
class_name default_enemy
#Due to some class issues this is now the default enemy mob, I'll have to look into
#this later.

var Owner = null
var sight_timer = 99
var acceleration = 16
var has_spawned = true
export var default_respawn_timer = 15
var respawn_timer = default_respawn_timer
var spawn_point = Vector3()
export var use_global_respawn_timer = true
var player_control = false
var is_implemented = false
var aggro_mode = 0
var remote_controller = null #System Team Members can control reaverbots in game this is how
#we identify their player node.

var player_camera = null #Used for directional movements on the Z axis based on
#the player that is currently controlling the reaverbot.
var net_sync_timer = 0.024
export var spawn_ai_mode = 0
export var default_ai_mode = 0
export var ai_mode = 0 #Used for enemies, 0 is roam, 1 is guard, 2 is alert 3 is Searching
var attacker = null
var target_timer = 2
var explode_now = false
var explode_now2 = false
#netplay variables
puppet var puppet_position = Vector3() setget puppet_position_set

puppet var puppet_rotation = 0
puppet var puppet_velocity = Vector3() setget puppet_velocity_set
puppet var puppet_rotation_degrees = Vector3() setget puppet_rotation_set
var hp2 = 99


puppet var remote_asplode2 setget remote_asplode2_set
master var remote_asplode setget remote_asplode_set

puppetsync var puppet_hp setget puppet_hp_set

# Called when the node enters the scene tree for the first time.
func _ready():
	set_network_master(1)
	max_speed = 128
	
	$"/root/MultiplayerGlobals".mob_array.append(self)
	Owner = self
	if use_global_respawn_timer == true:
		default_respawn_timer = $"/root/MultiplayerGlobals".mob_respawn_timer
	respawn_timer = default_respawn_timer
	
	team = default_team
#	my_player_number = 0
	jump_strength = 4
	gravity = 48
	speed = 0
	_model = $model
	mob_type = "enemy"
	team = 5
	pass # Replace with function body.

func _process(delta):
	
	if net_sync_timer > 0.00:
		net_sync_timer-=1*delta
		
	if net_sync_timer < 0.01:
		hp2 = hp
		if $"/root/MultiplayerGlobals".end_game == false:
			net_sync()
		net_sync_timer = 0.040
	
	
	if target_timer > 0.00:
		target_timer-=1*delta
	
	if target_timer < 0.01 and target == null:
		check_party_target()
		target_timer = 2
	
	if sight_timer > 0.00:
		if not target == null:
			sight_timer -=1*delta
	
	if sight_timer < 0.01:
		target = null
		previous_target = null
		ai_mode = default_ai_mode
		aggro_mode = 0
		$"/root/Groups".party_target[my_group_number] = null
		sight_timer = 5




func _physics_process(delta):
	if target == null and previous_target == null:
		if not ai_mode == default_ai_mode and not ai_mode == 9999:
			rotate_y(1*delta)
	
	if ai_mode == 2:
		if not target == null and not previous_target == null:
			up = 1
			follow2(delta)
	
	if ai_mode == 0:
		roam()



#
#func _on_sight_check_body_entered(body):
#	if body is Player:
#		if not team == body.team:
#			use_door = false
#			print("Target Sighted : "+body.character+"!")
#			sight_timer = 99999
#			if "alert_mode" in body:
#				body.alert_mode = true
#				if body.alert_mode == true:
#					body.start_alert_sfx = false
#
#			if "spotted" in body:
#				body.spotted = true
#			ai_mode = 2
#
#			if target == null:
#				target = body
#
#			if previous_target == null:
#				previous_target = body
	pass # Replace with function body.


#func _on_sight_check_body_exited(body):
#	if body is Player:
#		if not team == body.team:
#			if "alert_mode" in body:
#				body.alert_mode = false
#				body.start_alert_sfx = true
#
#			if $"/root/MultiplayerGlobals".reaverbots_can_use_doors == true:
#				use_door = true
#	#		target = null
#			sight_timer = 5
#			print("Lost Sight of : "+body.character+"!")
		
	pass # Replace with function body.


func check_party_target():
	if my_group_number > 0 and aggro_mode == 0 and not $"/root/Groups".party_target[my_group_number] == null:
		if target == null:
			target = $"/root/Groups".party_target[my_group_number]
			aggro_mode = 1
	
	if not target == null:
		aggro_mode = 0
		$"/root/Groups".party_target[my_group_number] = target
		sight_timer = 10
		if not ai_mode == 5 and not ai_mode == 2:
			ai_mode = 4
		
		if previous_target == null:
			previous_target = target
	pass

func net_sync():
	if is_network_master():
		rset_unreliable("puppet_position",get_global_transform())
		rset_unreliable("puppet_velocity",_velocity)
		rset_unreliable("puppet_rotation_degrees",$model.get_rotation_degrees())
		rset_unreliable("puppet_hp",hp)
#		rset("remote_asplode",explode_now)
#		rset("remote_asplode2",explode_now2)
	pass


func puppet_position_set(newpos):
	if not is_network_master():
		var new_transform
		scale = default_scale
#		set_global_transform(get_global_transform().interpolate_with(new_transform, 0.50))
		new_transform = newpos
		set_global_transform(get_global_transform().interpolate_with(new_transform, 0.35))
		
		rotation.z = 0
		rotation.x = 0
	pass
	
func puppet_velocity_set(newvel):
	puppet_velocity = newvel
	_velocity = puppet_velocity
	pass
	pass

func puppet_rotation_set(newrot):
	puppet_rotation_degrees = newrot
	$model.set_rotation_degrees(puppet_rotation_degrees)
	pass

func remote_asplode2_set(newhp):
#	explode_now2 = newhp
	pass

func remote_asplode_set(newsplode):
#	explode_now = newsplode
	pass

func puppet_hp_set(newhp):
	if newhp < 1:
		hp = -9999



