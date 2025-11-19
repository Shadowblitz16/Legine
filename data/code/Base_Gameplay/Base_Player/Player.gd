extends Base_Mob
class_name Player
export var current_character = "MML2RollMR"
#Do not change child node variables here, they are used to handle combat states
#Start child node variables.
var nickname = "Player 1"
var goal = false
var child_node = null #Do not change this, models use this to assign their animation player
var animtree = null #Animation tree for the parent to check the paremeters of.
var state_machine = null #This is the function that helps control animations 
#do not change it here.
#End child node variables#

var air_time = 1 #Time before a head hit will occur
var fall_check = false
#Combat variables'
var max_bars = 1.00 #Max health bars the player currently has.
var bars = max_bars #Number of health bars
var has_refractor = false
var grab_refractor = false
var vanish_timer = 0.14
var default_recoil = 2
var recoil = 0
var alert_mode = false
var start_alert_sfx = false #Set to true to play the alert_sfx once until
#alert is reset.

var held_refractors = 0
var ko_node = null
var area_node = null
var spawn_point = Vector3()
var respawn_timer = 0.1
var ko_timer = 7
var KO = 0
var has_spawned = false
var on_the_brink = false
var shield_timer = 0
var life_shield = 1
var input_timer = 0
var can_shoot = true
var energy_drain = 4 #Affects how fast a buster shot's energy drains until it queue's free
var shoot_timer = 1
var inside_enemy = 0 # Whether you're inside the enemy's damage box or not, used to calculate hits
#on hitbox enemies.

var zenny = 0
var default_recover_timer = 1
var default_hit_timer = 0.20
var hit_timer = default_hit_timer #How long getting hit will stun you.
var recover_timer = default_recover_timer #How long it takes to stand up after being knocked down will skip animations if they're too long, 
#so alter recover timer as needed for each character, normally we'd use animationplayer, but I've had bad luck with
#it, however if it works for you feel free to use it in your code, all of these values can be altered by child 
#or parent nodes, each player is their own instance after all just like each model.
var attacker = null
var recover_state = 0 #The current recovery state of the player, check func recovery
#to see what it does.

var platform_rotation = 0
var ground_hit = 0 #When the knockback state touches the ground
var head_hit = 0 #if the player hits their head or not when falling too far
var recover = 0 #If the player is currently recovering from a knockdown
var gui_timer = 1 #How fast the gui updates
var shadow_scale_multiplier = 1.50 #Affects shadow mesh
var shadow_node = null #Current shadow mesh/node
var birds_sfx = false #Mainly for MML1, but can be used for other areas as well -deprecated-
var max_spawns = 0
var spawn_number = 0 #Spawnpoint number to use
var wait_to_chat = 1
var Owner = null
var inside_enemy_timer = 3
var near_console = false
var activate_console = false
var console = null
var my_camera = null
var near_team_terminal = false
var old_springarm_parent = self
var reaver_selection = 0
var new_parent = null
var watching_reaverbot = false
var controlling_reaverbot = false
var iframes = false
var status_length = 15
var disable_camera = false
var knockback_hit_timer = 0.00099


#Networking
var nick = "Player "   #Nickname for online play
var weather_system = null
var ping = 0.024 #Ping Detection is not scripted yet, so this is the default for now
#Anything less than 1 is milliseconds Netsync timer 1 should be set based on ping
#however ping detection is not currently scripted.

var net_sync_timer = 0.016+ping # <- This timer should be used for immediate physics tasks
#Such as where the player is looking their velocity and their xyz location


var net_sync_timer2 = 0.080 # <- This timer is for less intensive tasks like animations and such, 
#stuff that the animation player can mostly do on its own, but still needs a decent update 
#rate to look normal in gameplay.


var net_sync_timer3 = 0.120 # <- this timer is much slower, and should only be used for static values
#like quests inventory and currently equipped weapons gear or upgrades.


var toggle_time = 0.250
var gui_node = null
var my_model = null
var KO_check = 0
var is_firing = false


#Network Puppet Variables
puppet var puppet_position = Vector3() setget puppet_position_set

puppet var puppet_rotation = 0
puppet var puppet_velocity = Vector3() setget puppet_velocity_set
puppet var puppet_rotation_degrees = Vector3() setget puppet_rotation_set
puppet var puppet_state = "null" setget puppet_state_set
puppet var puppet_state2 = "null" setget puppet_state2_set
puppet var puppet_animation setget puppet_animation_set
puppet var puppet_on_floor setget puppet_on_floor_set
puppet var puppet_character setget puppet_character_set
puppet var puppet_use_door setget puppet_use_door_set
puppet var puppet_refractor_icon setget puppet_refractor_icon_set
puppet var puppet_team setget puppet_team_set
puppet var puppet_ko setget puppet_ko_set

puppetsync var puppet_is_firing setget puppet_is_firing_set

puppet var puppet_animation_state setget puppet_animation_state_set

puppetsync var puppet_shoot_timer setget puppet_shoot_timer_set
puppetsync var puppet_input_timer setget puppet_input_timer_set
puppetsync var puppet_cam_rotation setget puppet_cam_rotation_set

puppet var puppet_nick setget puppet_nick_set


puppetsync var puppet_fire setget puppet_fire_set
puppetsync var puppet_status_timer setget puppet_status_timer_set


#Unsorted variables
var node_network_id
var animation_data = null
var sync_timer = 0.5
var on_floor = false
var inst_id = self
var join_timer = 0.050
var name_set = false
var character_set = false
var action_timer = 0.500
var spawn_team = 0
var pup_anim_state = "null"
var pup_anim_state2 = "null"
var current_animation = "null"
var animation_to_use = "null"
var end_look_at = false
var current_platform = null
var current_thing = null
var thing = null
var thing_parent = null
var thing_velocity = Vector3()
var thing_angular = Vector3()
var ledge_node = null
var trigger_lol_now = false
var chat_with_npc = false
var talk_wait = false


#Below is used for weapon attacks like the buster typically used for bigger characters like Teisel
#and Bon Bonne.
var buster_x_adjust = 0
var buster_y_adjust = 0
var buster_z_adjust = 0


var spec_weapon_x_adjust = 0
var spec_weapon_y_adjust = 0
var spec_weapon_z_adjust = 0
func _ready():
	#Checks if the weather node exists.
	weather_system = get_node_or_null("weather_particles")
	if not weather_system == null:
		weather_system.set_as_toplevel(true)
		pass
	
	#Raycast for ledge grabbing
	ledge_node = get_node_or_null("ledge_check")
	speed = 0.00
	
	$"/root/MultiplayerGlobals".show_music = true
	nick = $"/root/MultiplayerGlobals".nickname #Sets online nickname, 
	#can be set at the title screen of the game
	
	armor = 1.25 #damage is multiplied by armor, so if you want less armor increase this value,
	#if you wnat more armor decrease it, anything below 0 will heal you.
	
	default_knockback_defense = 2.4 #Hits before a knockdown occurs knockback damage is a per mob 
	#basis, if it is below 0.00 you will be knocked down.
	
	gravity = default_gravity
	inside_ruin = $"/root/MultiplayerGlobals".inside_ruin
	fire = false
	Owner = self
	
	if special_weapon == 1:
		max_special_weapon_energy = 20
		special_weapon_energy = max_special_weapon_energy
		
	if special_weapon == 2:
		max_special_weapon_energy = 60
		special_weapon_energy = max_special_weapon_energy
	
	special_weapon = 2
	
	if $"/root/MultiplayerGlobals".offline_mode == true:
		my_player_number = $"/root/MultiplayerGlobals".current_players
		$"/root/MultiplayerGlobals".current_players+=1
		
	
	
	if my_player_number == 0:
		p1 = my_player_number
		
	if my_player_number == 1:
		p2 = my_player_number
		
	if my_player_number == 2:
		p3 = my_player_number
		
	if my_player_number == 3:
		p4 = my_player_number
	
	randomize()
	mob_id = self
	mob_type = "player"
	
	$"/root/MultiplayerGlobals".player_array.append(self)
	
	max_spawns = $"/root/MultiplayerGlobals".spawn_node.size()
	
	
	if $"/root/MultiplayerGlobals".number_of_players > 0:
		
		update_spawns()
		
	if $"/root/MultiplayerGlobals".number_of_players < 2:
		update_spawns()
	
	jump_strength = 8.00  #Jump Spring Height is 13.00 Default Jump is 8.00
	
	
	
	
	power = 8 #Used for buster damage, might be deprecated I have to recheck the buster code edits.
	
	shadow_node = get_node_or_null("shadow2")
	if not shadow_node == null:
		shadow_node.set_scale(shadow_node.get_scale()*shadow_scale_multiplier)
	
#	team = 0
	
	$"/root/MultiplayerGlobals".maxhp = maxhp
	$"/root/MultiplayerGlobals".hp = hp
	$"/root/MultiplayerGlobals".life_shield = life_shield
	
	knockback_armor = 1.00
	if mob_type == "player":
		
		if gametype == "MML":
			buster_shot = load("res://data/Assets/models/entities/buster/buster_shot1.tscn")
		
		if get_network_master() == 1:
			turn_camera = true #Default Camera Control, set to false to enable mouse turning.
			cam = load("res://data/code/Base_Gameplay/Base_Player/SpringArm.tscn")
			var cam_instance = cam.instance()
			add_child(cam_instance)
			_SpringArm = get_node_or_null("SpringArm")
			my_camera = get_node_or_null("SpringArm")
#			_SpringArm.translate(Vector3(0,cam_y_adjust,0))
		
		_model = $model

		print("My camera is "+str(my_camera))
#		print(_SpringArm.name)
#		cam_rotation = _SpringArm.rotation
		
		
	print(current_character)
	print("Team "+str(team))
	if $"/root/MultiplayerGlobals".offline_mode == false:
		p1 = 0
		p2 = -99
		p3 = -99
		p4 = -99
		p_text = "_p1"
	pass # Replace with function body.
#	state_machine.start("idle")
	
	if is_network_master():
		if p1 == 0:
			$nickname.text = nick+" "+str(node_network_id)
		
		if p2 == 1:
			$nickname.text = nick+" "+str(node_network_id)
		
		if p3 == 2:
			$nickname.text = nick+" "+str(node_network_id)
		
		if p4 == 3:
			$nickname.text = nick+" "+str(node_network_id)
	
	if is_network_master() and character_set == false and $"/root/MultiplayerGlobals".offline_mode == false:
		current_character = $"/root/MultiplayerGlobals".char_name_list[$"/root/MultiplayerGlobals".player0_character]
		_model.update_character(current_character)
		
	if not is_network_master() and character_set == false and $"/root/MultiplayerGlobals".offline_mode == false:
		current_character = $"/root/MultiplayerGlobals".char_name_list[$"/root/MultiplayerGlobals".player0_character]
		_model.update_character(current_character)
	spawn_team = team
	update_spawns()
	
	
func _process(delta):
	
	if $"/root/MultiplayerGlobals".is_paused == true:
		wait = 1
	
	if gui_node == null:
		gui_node = get_node_or_null("GUI_Node")
	else:
		if not state == "knockback" and not state == "hit" and not state == "recover" and not state == "knockback2":
			wait = gui_node.wait
		if toggle_time > 0.00:
			toggle_time-=1*delta
		
		if Input.is_action_just_pressed("start"+p_text) and toggle_time < 0.01:
			if $"/root/MultiplayerGlobals".can_pause == true and not gui_node == null:
				if $GUI_Node/pause_menu.is_visible() == false:
					$GUI_Node/pause_menu.set_visible(true)
					$GUI_Node/pause_menu.set_process(true)
					toggle_time = 0.250
					wait = 1
					$"/root/MultiplayerGlobals".is_paused = true
					return
				else:
					if not gui_node == null:
						$GUI_Node/pause_menu.set_visible(false)
						$GUI_Node/pause_menu.set_process(false)
						$"/root/MultiplayerGlobals".is_paused = false
						if not state == "knockback" and not state == "hit" and not state == "recover" and not state == "knockback2":
							wait = 0
						toggle_time == 0.250
						return
				
	
	
	if not weather_system == null:
		var my_coords = get_global_transform().origin
		var my_rotation = get_rotation_degrees()
		if is_instance_valid(weather_system):
			weather_system.set_translation(Vector3(my_coords.x,my_coords.y+5,my_coords.z))
			weather_system.set_rotation_degrees(my_rotation)
			if not is_network_master():
				weather_system.queue_free()
	
	if not is_network_master():
		if not gui_node == null:
			$GUI_Node.set_visible(false)
	
	if KO_check < -999:
		has_refractor = false
		held_refractors = 0
		grab_refractor = false
		use_door = false
	
	if use_door == true:
		action_timer-=1*delta
		if action_timer < 0.01:
			use_door = false
			if not team == spawn_team:
				explode()
			action_timer = 0.500
	
	if sync_timer > 0.00:
		sync_timer-=1*delta
	
	if join_timer > 0.00:
		join_timer -=1*delta
	
	if knockback_hit_timer < 0.0001:
		knockback_hit_timer = 0.00099
	
	if join_timer < 0.01:
		if $"/root/MultiplayerGlobals".is_client == true:
			if not get_tree().get_network_unique_id() == node_network_id:
				disable_camera = true
		
		if $"/root/MultiplayerGlobals".is_host == true:
			if not get_network_master() == 1:
				disable_camera = true
		
		if p1 == 0:
			$nickname.text = nick+" "+str(node_network_id)
		
		if p2 == 1:
			$nickname.text = nick+" "+str(node_network_id)
		
		if p3 == 2:
			$nickname.text = nick+" "+str(node_network_id)
		
		if p4 == 3:
			$nickname.text = nick+" "+str(node_network_id)
		join_timer = 0.250
	
	
	if not is_network_master():
		fall_timer = 0
	
	if is_network_master():
		if $"/root/MultiplayerGlobals".disable_knockdown == true and hp > 0.01:
			if hp > 0.00:
				knockback_defense = 9999
			
			if hp < 0.01:
				knockback_defense = -9999
				life_shield = -99
				pass
		
		if $"/root/MultiplayerGlobals".disable_hit_state == true:
			armor = 4
		
		if hp < 1 and bars > 0:
			hp = maxhp
			bars-=1
	#	if Input.is_action_just_pressed("hit_the_player"):
	#		turn_camera = true #Default Camera Control, set to false to enable mouse turning.
	#		cam = preload("res://data/Base_Gameplay/Base_Player/SpringArm.tscn")
	#		var cam_instance = cam.instance()
	#		add_child(cam_instance)
	#		_SpringArm = get_node_or_null("SpringArm")
	#		my_camera = get_node_or_null("SpringArm")
		
		if net_sync_timer > 0.00:
			net_sync_timer-=1*delta
			
		if net_sync_timer < 0.01:
			if KO < -100:
				has_refractor = false
				held_refractors = 0
				grab_refractor = false
				use_door = false
			if $"/root/MultiplayerGlobals".end_game == false and $"/root/MultiplayerGlobals".offline_mode == false:
				net_sync()
			net_sync_timer = 0.016+ping




		if net_sync_timer2 > 0.00:
			net_sync_timer2-=1*delta
			
		if net_sync_timer2 < 0.01:
			if KO < -100:
				has_refractor = false
				held_refractors = 0
				grab_refractor = false
				use_door = false
			if $"/root/MultiplayerGlobals".end_game == false and $"/root/MultiplayerGlobals".offline_mode == false:
				net_sync2()
			net_sync_timer2 = 0.080



		if net_sync_timer3 > 0.00:
			net_sync_timer3-=1*delta
			
		if net_sync_timer3 < 0.01:
			if KO < -100:
				has_refractor = false
				held_refractors = 0
				grab_refractor = false
				use_door = false
			if $"/root/MultiplayerGlobals".end_game == false and $"/root/MultiplayerGlobals".offline_mode == false:
				net_sync3()
			net_sync_timer3 = 0.120





	#	if $"/root/MultiplayerGlobals".game_has_ended == true:
	#		if wait == 0:
	#			wait = 1
	#
	#	if $"/root/MultiplayerGlobals".game_has_ended == false:
	#		if wait == 1:
	#			wait = 0
				
		
		if status_length > 0.01:
			status_length-=1*delta
			
		if status_length < 0.01:
			fire = false
			ice = false
			leak = false
			electric = false
			healing = false
			
			status_length = 15
		
	#	print("Iframes are "+str(iframes))
		if team == 4:
			if watching_reaverbot == true:
				if not gui_node == null:
					$GUI_Node.watching = true
				watch_reaverbot()
			
			if controlling_reaverbot == false and watching_reaverbot == false:
				if not gui_node == null:
					$GUI_Node.watching = false
				_SpringArm.spring_arm_target = null
			
			if is_network_master():
				if Input.is_action_just_pressed("use_door"+p_text) and near_team_terminal == true:
					
					if team == 4:
						watch_reaverbot()
					pass
		
		if Input.is_action_just_pressed("use_door"+p_text) or use_door == true:
			if is_network_master():
				if talk_wait == false and movement_wait == 0:
					wait_to_chat = 2
					chat_with_npc = true
			
			use_door = true
		
			if near_console == true:
				activate_console = true
			
			if not console == null:
				if console.required_keys == $"/root/MultiplayerGlobals".keys_have:
					console.shield_down = true
					
				if not console.required_keys == $"/root/MultiplayerGlobals".keys_have:
#					$"/root/MultiplayerGlobals".fail_sfx.play()
					print("Not enough keys!")
					pass
			
			if console == null:
#				$"/root/MultiplayerGlobals".fail_sfx.play()
				print("Error : Console is null!")
				pass
			pass
		
		
		if fire == true or ice == true:
			if hp < 1 and bars < 1:
				life_shield = -99
				on_the_brink = true
			hp-=4*delta
		
		if check_status_timer > 0.0001:
			check_status_timer-=1*delta
			
		if check_status_timer < 0.001:
			if fire == true:
				$model/fire_particles.set_visible(true)
				$model/fire_particles.set_emitting(true)
				
			if fire == false:
				$model/fire_particles.set_visible(false)
				$model/fire_particles.set_emitting(false)
			check_status_timer = 0.075
		
		if is_network_master():
			if Input.is_action_just_pressed("infinite_weapon_energy"):
				max_special_weapon_energy = 9999
				special_weapon_energy = max_special_weapon_energy
			
		
		if inside_enemy_timer > 0.00 and inside_enemy > 0:
			inside_enemy_timer -=1*delta
		
		if inside_enemy_timer < 0.01:
			inside_enemy = 0
			inside_enemy_timer = 3
			
		if inside_enemy == 0:
			inside_enemy_timer = 3
			
	#	print(nickname+" has the refractor = "+str(has_refractor))
	#	print(current_character+" Team is "+str(team))
		if goal == true and team == 0:
			$"/root/MultiplayerGlobals".digger_team_score+=1
			goal = false
		
		if mob_type == "player":
			if p1 == 0:
				pad_number = 0
				
			if p2 == 1:
				pad_number = 1
				
			if p3 == 2:
				pad_number = 2
				
			if p4 == 3:
				pad_number = 3
			
			if recoil > 0.00 and not state == "knockback" and not state == "knockback2" and not state == "recover" and KO == 0:
				iframes = true
				vanish_timer-=1*delta
				
				if vanish_timer > 0.07:
					$model.set_visible(true)
					
				if vanish_timer < 0.07:
					$model.set_visible(false)
				
				if vanish_timer < 0.01:
					$model.set_visible(true)
					vanish_timer = 0.14
				
				recoil-=1*delta
	#			print(recoil)
			
			if recoil < 0.01:
				iframes = false
				$model.set_visible(true)
		
		
		if $"/root/MultiplayerGlobals".pvp == false:
			team = 0
		
		if fall_timer > 15:
			hp-=9999
			state = "KO"
			KO = 1
			knockback2(delta)
			KO_Player()
			fall_timer = -9999
			
			
		
		if state == "KO" and not ko_node == null:
			can_shoot = false
			if ko_timer > 0.00:
				ko_node.set_visible(true)
				ko_timer-=1*delta
			
			if respawn_allowed == true:
				if ko_timer < 0.01 and visible == true:
					ko_node.set_visible(false)
					ko_timer = 0.00
					explode()
					set_visible(false)
		
			if not ko_node == null:
				ko_node.text = "Down for the count!"+"\n"+str(round(ko_timer))
		
		if respawn_timer > 0.00:
			respawn_timer -=1*delta
		
		if respawn_timer < 0.01 and has_spawned == false:
			respawn()
		
		
		if hp < 0:
			knockback_defense = -99
		
		if gui_timer > 0.00:
			if start_alert_sfx == false and alert_mode == true:
				$SFX/alert_sfx.play()
				start_alert_sfx = true
				pass
	#		print(life_shield)
			if not $"/root/MultiplayerGlobals".gui_node == null:
				$"/root/MultiplayerGlobals".gui_node.alert = alert_mode
			gui_timer -=16*delta
		
		if gui_timer < 0.01:
			if $"/root/MultiplayerGlobals".force_jump_springs == true:
				jump_strength = 13
			
			if has_refractor == true:
				$refractor_icon.set_visible(true)
			
			if has_refractor == false:
				$refractor_icon.set_visible(false)
				
			$"/root/MultiplayerGlobals".life_shield = life_shield
	#		print(hp)
			$"/root/MultiplayerGlobals".hp = hp
			$"/root/MultiplayerGlobals".maxhp = maxhp
			if ko_node == null and not gui_node == null:
				if not $"/root/MultiplayerGlobals".gui_node == null:
					area_node = $"/root/MultiplayerGlobals".gui_node.get_node("Area")
					ko_node = $GUI_Node/KO
			gui_timer = 1
		
		if shield_timer < 0.01 and life_shield == 2:
			life_shield = 1
			
		if shield_timer > -0.01 and not life_shield == 0 and not life_shield == -99 and hp > 0:
			life_shield = 2
			shield_timer-=1*delta
		
		
		if knockback_defense < 0.01 and is_on_floor() and state == "hit" and iframes == false:
			if hp < 0:
				life_shield = -99
			state = "knockback"
			knockback_defense = default_knockback_defense
		
		if knockback_defense < default_knockback_defense and not state == "hit":
			knockback_defense+=1*delta
	
			
			
			

func _physics_process(delta):
	if not is_network_master():
		gravity = 0
		_velocity.y = 0.00
	
	if is_network_master():
		if wait_to_chat > 0.00:
			wait_to_chat-=1*delta
			
		if wait_to_chat < 0.01:
			talk_wait = false
			chat_with_npc = false
			wait_to_chat = 1.00
			pass
			
		if not KO == 0:
			KO_Player()
			
		if $ledge_check.is_colliding() == true and $ledge_free_check.is_colliding() == false:
			if _velocity.y < -0.1 and not is_on_floor() and ledge_grab_check == false:
				state_machine.start("begin_ledge_grab")
				ledge_grab_check = true
#				translate(Vector3(0,0.015,0))
		
		if $ledge_check.is_colliding() == false or $ledge_free_check.is_colliding() == true:
			ledge_grab_check = false
			gravity = default_gravity
			
		if ledge_grab_check == true:
			gravity = 0.00
			_velocity.y = 0.0000
			
		if Input.is_action_just_pressed("up"+p_text) and ledge_grab_check == true:
			_velocity.y = jump_strength
			state_machine.start("ledge_pull")
			ledge_grab_check = false
			
		$ledge_check.set_rotation_degrees(_model.get_rotation_degrees())
		$ledge_free_check.set_rotation_degrees(_model.get_rotation_degrees())
		
		
	if can_shoot == true:
		if wait == 0 and recover == 0 and not state == "knockback":
			if Input.is_action_just_pressed("special"+p_text):
				var launch_direction = -transform.basis.z * delta * speed
				if special_weapon == 1:
					if special_weapon_energy > 0:
						var weapon_node = splash_mine_node.instance()
						weapon_node.parent = self
						weapon_node.direction = launch_direction*speed
						var weapon_rotation = $SpringArm.get_rotation_degrees()
						weapon_node.set_rotation_degrees(weapon_rotation)
						weapon_node.set_as_toplevel(true)
						add_child(weapon_node)
				
				if special_weapon == 2:
					special_weapon_energy-=2
						
			
			if Input.is_action_pressed("special"+p_text):
				shield_instance = get_node("shield_area")
				if special_weapon == 2:
					if special_weapon_energy > 0.00:
						$shield_area.set_visible(true)
						special_weapon_energy-=1*delta
					
					if special_weapon_energy < 0.01:
						$shield_area.set_visible(false)
						
						pass
		
		
		if is_firing == true:
			if not animtree == null and is_network_master():
				animtree.set("parameters/conditions/shooting",true)
				animtree.set("parameters/conditions/running",false)
				animtree.set("parameters/conditions/start",false)
				animtree.set("parameters/conditions/on_floor",false)
				animtree.set("parameters/conditions/ground_hit",false)
				animtree.set("parameters/conditions/jumping",false)
				animtree.set("parameters/conditions/fw_jumping",false)
				animtree.set("parameters/conditions/back_hit",false)
				animtree.set("parameters/conditions/start",false)
				animtree.set("parameters/conditions/head_hit",false)
			spawn_buster_shot(delta)
			
			
			
	pass

	if Input.is_action_just_released("special"+p_text):
		if special_weapon == 2:
			$shield_area.set_visible(false)
				
	if special_weapon == 2:
		if $shield_area.is_visible() == false:
			special_weapon_energy+=0.25*delta
			if special_weapon_energy > max_special_weapon_energy:
				special_weapon_energy = max_special_weapon_energy
		
	
	if Input.is_action_pressed("fire"+p_text) and state == "null":
		if is_network_master() and not state == "hit":
			is_firing = true
		pass
		
	if Input.is_action_just_released("fire"+p_text) and state == "null":
		if is_network_master():
			is_firing = false
		pass
	
	
	if input_timer < 0.01 and can_shoot == true:
		if is_firing == true:
			if not animtree == null and is_network_master():
				state_machine.start("shoot")
				animtree.set("parameters/conditions/shooting",true)
				animtree.set("parameters/conditions/running",false)
				animtree.set("parameters/conditions/start",false)
				animtree.set("parameters/conditions/on_floor",false)
				animtree.set("parameters/conditions/ground_hit",false)
				animtree.set("parameters/conditions/jumping",false)
				animtree.set("parameters/conditions/fw_jumping",false)
				animtree.set("parameters/conditions/back_hit",false)
				animtree.set("parameters/conditions/start",false)
				animtree.set("parameters/conditions/head_hit",false)
			shoot_timer = -1
	#		print(shoot_timer)
			spawn_buster_shot(delta)
			input_timer = 1
				
		
		
		
		
		pass
		
	if can_shoot == true and is_network_master():
		if Input.is_action_just_released("fire"+p_text):
			is_firing = false
			if not state == "knockback2" and is_network_master():
				if not animtree == null and not state == "knockback" and not state == "hit" and recover == 0:
					animtree.set("parameters/conditions/shooting",false)
					animtree.set("parameters/conditions/idle",true)
					state_machine.start("idle")
					
		
		
		if is_network_master():
			if not is_on_floor():
				current_platform = null
				current_thing = null
				thing = null
			
			
			if is_on_floor():
				if Input.is_action_just_pressed("jump"+p_text) and wait == 0 and movement_wait == 0:
					if not $SFX/jump_sfx.get_stream() == null:
						$SFX/jump_sfx.play()
					current_platform = null
					current_thing = null
						

			
			
			if Input.is_action_just_pressed("hit_the_player"):
				if p1 == 0:
					if life_shield == -99:
						knockback_defense = -99
						wait = 1
					
					hp-=8*armor
					
					if not $SFX/hit_sfx.get_stream() == null:
						$SFX/hit_sfx.play()
					
					if not is_on_floor():
						hit_timer = default_hit_timer
						iframes = true
						state = "knockback"
						wait = 1
				
					
					if is_on_floor():
						if not state_machine == null and is_network_master():
							animtree.set("parameters/conditions/idle",false)
							animtree.set("parameters/conditions/running",false)
							state_machine.stop()
							state_machine.start("idle")
							state_machine.travel("hit")
						hit_timer = default_hit_timer
						state = "hit"
						knockback_defense-=0.25*knockback_armor
						wait = 1
			pass
		if inside_enemy == 1 and recoil < 0.01 and iframes == false and knockback_hit_timer < 0.001:
			if $"/root/MultiplayerGlobals".disable_hit_state == true:
				hp-=oncoming_damage*armor*delta
			
			if not state == "knockback2" and not state == "knockback":
				if not is_on_floor():
					hit_timer = default_hit_timer
					iframes = true
					state = "knockback"
					wait = 1
			
				
				if is_on_floor():
					if not state_machine == null and is_network_master():
						animtree.set("parameters/conditions/idle",false)
						animtree.set("parameters/conditions/running",false)
						state_machine.stop()
						state_machine.start("idle")
						state_machine.travel("hit")
					hit_timer = default_hit_timer
					state = "hit"
					knockback_defense-=0.25*knockback_armor
					wait = 1
				knockback_hit_timer = 0.00099
			pass
			
				
				
				
		if state == "null" and not is_on_floor() and wait == 0:
			
			if not animtree == null and is_network_master():
				animtree.set("parameters/conditions/recover",false)
			
			if not _velocity.x == 0.00 or not _velocity.z == 0.00:
				if not animtree == null and is_network_master():
					animtree.set("parameters/conditions/idle",true)
					animtree.set("parameters/conditions/running",false)
					animtree.set("parameters/conditions/jumping",false)
					animtree.set("parameters/conditions/fw_jumping",true)
				pass
			
			if _velocity.x == 0.00 and _velocity.z == 0.00:
				if not animtree == null and is_network_master():
					animtree.set("parameters/conditions/idle",true)
					animtree.set("parameters/conditions/running",false)
					animtree.set("parameters/conditions/fw_jumping",false)
					animtree.set("parameters/conditions/jumping",true)
				pass
				
			if not _velocity.x == 0.00 or not _velocity.z == 0.00 and not state == "hit" and not state == "knockback" and not state == "recover":
				if _velocity.y <= -0.01 and fall_check == false:
					if not animtree == null and is_network_master():
						state_machine.stop()
						state_machine.start("fw_fall")
						animtree.set("parameters/conditions/idle",true)
						animtree.set("parameters/conditions/running",false)
						animtree.set("parameters/conditions/jumping",false)
						animtree.set("parameters/conditions/fw_jumping",true)
					fall_check = true
				pass
			
			if _velocity.x == 0.00 and _velocity.z == 0.00:
				if _velocity.y < -0.25 and fall_check == false:
					if not animtree == null and is_network_master():
						state_machine.start("fall")
						animtree.set("parameters/conditions/idle",true)
						animtree.set("parameters/conditions/running",false)
						animtree.set("parameters/conditions/fw_jumping",false)
						animtree.set("parameters/conditions/jumping",true)
					fall_check = true
				pass
				
				
				
		if state == "null" and is_on_floor() and wait == 0:
			if not $SFX/land_sfx.get_stream() == null and fall_check == true:
				$SFX/land_sfx.play()
			
			fall_check = false
			if not _velocity.x == 0.00 or not _velocity.z == 0.00:
				if not animtree == null and is_network_master():
					animtree.set("parameters/conditions/idle",false)
					animtree.set("parameters/conditions/running",true)
					animtree.set("parameters/conditions/fw_jumping",false)
					animtree.set("parameters/conditions/jumping",false)
				pass
			
			if _velocity.x == 0.00 and _velocity.z == 0.00:
				if not animtree == null and is_network_master():
					animtree.set("parameters/conditions/idle",true)
					animtree.set("parameters/conditions/running",false)
					animtree.set("parameters/conditions/fw_jumping",false)
					animtree.set("parameters/conditions/jumping",false)
				pass
			if not animtree == null and is_network_master():
				if animtree.get("parameters/conditions/recover") == false:
					animtree.set("parameters/conditions/jumping",false)
					animtree.set("parameters/conditions/idle",true)
					animtree.set("parameters/conditions/running",false)
					animtree.set("parameters/conditions/fw_jumping",false)
					animtree.set("parameters/conditions/jumping",false)
					animtree.set("parameters/conditions/recover",true)
					state_machine.stop()
					state_machine.start("fw_recover")
					pass
		#running animation code
		

		
		
		#recover from knockback.
		if state == "recover":
			recover(delta)
			pass
		
		
		#Knockback
		if state == "knockback":
			recoil = 99
			if not $SFX/knockback_sfx.get_stream() == null:
				$SFX/knockback_sfx.play()
			if not animtree == null and is_network_master():
				animtree.set("parameters/conditions/idle",false)
				animtree.set("parameters/conditions/running",false)
				animtree.set("parameters/conditions/fw_jumping",false)
				animtree.set("parameters/conditions/jumping",false)
				state_machine.stop()
				state_machine.start("idle")
				state_machine.start("knockback")
			_snap_vector = Vector3.ZERO
			translate(Vector3(0,0.50,0))
			_velocity.y = 8.50*0.575
			state = "knockback2"
		#End Knockback
		
		
		
		#Knockback2
		if state == "knockback2":
			recoil = 99
			gravity = default_gravity*0.65
			knockback2(delta)
		#end knockback2
		
		
		if state == "hit":
			if not animtree == null and is_network_master():
				animtree.set("parameters/conditions/idle",false)
				animtree.set("parameters/conditions/running",false)
				animtree.set("parameters/conditions/hit",true)
			wait = 1
			hit(delta)
			
			if $"/root/MultiplayerGlobals".disable_hit_state == true:
				if hp > 0.01:
					hit_timer = 0.00
				recoil = 0.02
				speed = 0
			else:
				hit_timer -=1*delta
			
			if hit_timer < 0.01:
				wait = 0
				state = "null"
				hit_timer = default_hit_timer
			
			
			
		if $floor_check.is_colliding() and thing == null:
	#		print("Touching Moving Platform")
			thing = $floor_check.get_collider()
			thing_parent = thing.get_parent().get_parent()
			if thing_parent is Cars or thing_parent is Vehicles:
				current_platform = thing_parent
				current_thing = thing
				thing_velocity = get_floor_velocity()
				_velocity.x = thing_velocity.x
				_velocity.z = thing_velocity.z
				thing_angular = thing.get_constant_angular_velocity()
#				print(str(thing_angular))
				platform_rotation  = thing_parent.get_rotation_degrees().y
	#			_SpringArm.set_rotation_degrees(Vector3(_SpringArm.get_rotation_degrees().x,platform_rotation-180,_SpringArm.get_rotation_degrees().z))
	#			_model.set_rotation_degrees(Vector3(_model.get_rotation_degrees().x,platform_rotation,_model.get_rotation_degrees().z))
		
	
	if not thing == null:
		if is_instance_valid(thing_parent) and is_instance_valid(thing):
			if thing_parent is Cars or thing_parent is Vehicles:
				current_platform = thing_parent
				current_thing = thing
	#			thing.set_constant_linear_velocity(thing_parent._velocity)
				thing_velocity = get_floor_velocity()
				_velocity.x = thing_velocity.x
				_velocity.z = thing_velocity.z
				thing_angular = thing.get_constant_angular_velocity()
#				print(str(thing_angular))
				platform_rotation  = thing_parent.get_rotation_degrees().y
		



func hit(delta):
	if not attacker == null:
		pass
	
	is_firing = false
	if recoil < 0.01:
		shield_timer = 1
		if is_on_floor():
			_velocity -= _model.transform.basis.z * speed * knockback_strength*0.75
			
			if is_on_floor():
				_velocity = move_and_slide_with_snap(_velocity,_snap_vector,Vector3.UP,true,4,deg2rad(30))
			
			if not is_on_floor():
				move_and_slide(_velocity,Vector3.UP,true,4,deg2rad(30))
		
	pass


func knockback2(delta):
	speed = 9.00
#	if not attacker == null and end_look_at == false:
#		var hit_direction = _model.get_rotation_degrees()
#		var attacker_dir = attacker.get_rotation_degrees()
#		_model.look_at(attacker.get_global_transform().origin,Vector3.UP)
#		_model.rotate_object_local(Vector3.UP, PI)
#		rotation.x = 0
#		rotation.z = 0
#		end_look_at = true
	
	ledge_grab_check = false
	is_firing = false
	iframes = true
	$shield_area.set_visible(false)
	recoil = 99
	shield_timer = 2
	if air_time > -30.01:
		air_time -=1*delta
	
	if not is_on_floor():
		_velocity -= _model.transform.basis.z * speed * knockback_strength
		
		if air_time < -11.00:
			hp-=9999
			state = "KO"
			KO = 1
			KO_Player()
	
	if is_on_floor() and _velocity.y < 0.1:
		print(self.name+" has landed : "+str(is_on_floor()))
		if air_time > 0.01:
			state = "recover"
		
		if air_time < 0.01:
			head_hit = 1
			hp-=8
			state = "recover"
			
	
	if is_on_floor():
		_velocity = move_and_slide_with_snap(_velocity,_snap_vector,Vector3.UP,true,4,deg2rad(30))
	
	if not is_on_floor():
		move_and_slide(_velocity,Vector3.UP,true,4,deg2rad(30))
	
	pass

func recover(delta):
	end_look_at = false
	iframes = true
	recoil = default_recoil
	if not is_on_floor():
		print(self.name+" : fell off a cliff in the recovery state.")
		if not animtree == null:
			state_machine.stop()
			state_machine.start("fall")
		state = "null"
		wait = 0
		recover = 0
		return
	
	if recover == 0 and head_hit == 0:
		if on_the_brink == true:
			recover = 0
			KO = 1
			ko_timer = 7
			KO_Player()
		gravity = default_gravity
		if not $SFX/ground_hit_sfx.get_stream() == null:
			$SFX/ground_hit_sfx.play()
		air_time = 1
		if not animtree == null:
			state_machine.stop()
			state_machine.start("idle")
			state_machine.start("ground_hit")
			recover = 1
			iframes = true
	
	if recover == 1 and head_hit == 0:
		if hp < 1 and bars < 1:
			life_shield = -99
		_velocity -= _model.transform.basis.z * speed*0.75
		_velocity = move_and_slide_with_snap(_velocity, _snap_vector, Vector3.UP, true)
		recover_timer-=2.50*delta
		if recover_timer < 0.1:
			if not animtree == null:
				state_machine.stop()
				state_machine.start("idle")
				state_machine.start("get_up")
			recover = 2
			recover_timer = default_recover_timer
	
	
	if recover == 2 and head_hit == 0:
		recover_timer-=1.65*delta
		if recover_timer < 0.1:
			if not animtree == null:
	#			state_machine.stop()
	#			state_machine.start("get_up")
				state_machine.travel("idle")
			recover = 3
	
	
	
	if recover == 3 and head_hit == 0:
		if hp < 1 and bars < 1 and life_shield == -99:
			on_the_brink = true
		if not animtree == null:
	#		state_machine.start("idle")
	#		state_machine.start("fw_recover")
			pass
			
		state = "null"
		recover_timer = default_recover_timer
		wait = 0
		iframes = false
		recover = 0
		pass
	
	#Begin Head Hit if air timer < 0.01
	if recover == 0 and head_hit == 1:
		if on_the_brink == true:
			recover = 0
			KO = 1
			ko_timer = 7
			KO_Player()
		gravity = default_gravity
		if not $SFX/ground_hit_sfx.get_stream() == null:
			$SFX/ground_hit_sfx.play()
		air_time = 1
		if not animtree == null:
			state_machine.stop()
			state_machine.start("idle")
			state_machine.start("head_hit")
			recover = 1
			iframes = true
			recoil = default_recoil
	
	if recover == 1 and head_hit == 1:
		if hp < 1 and bars < 1:
			life_shield = -99
		_velocity -= _model.transform.basis.z * speed*0.75
		_velocity = move_and_slide_with_snap(_velocity, _snap_vector, Vector3.UP, true)
		recover_timer-=1.75*delta
		if recover_timer < 0.1:
			if not animtree == null:
				state_machine.stop()
				state_machine.start("idle")
				state_machine.start("head_get_up")
			recover = 2
			recover_timer = default_recover_timer
	
	
	if recover == 2 and head_hit == 1:
		if hp < 1 and bars < 1:
			life_shield = -99
		recover_timer-=1.25*delta
		if recover_timer < 0.1:
			if not animtree == null:
				state_machine.stop()
				state_machine.start("head_get_up")
				state_machine.travel("idle")
			recover = 3
	
	
	
	if recover == 3 and head_hit == 1:
		if hp < 1 and life_shield == -99 and bars < 1:
			on_the_brink = true
		if not animtree == null:
			state_machine.stop()
			state_machine.start("idle")
			state_machine.start("fw_recover")
		state = "null"
		recover_timer = default_recover_timer
		head_hit = 0
		wait = 0
		iframes = false
		recover = 0
		pass
	
	
	
	pass



func spawn_buster_shot(delta):
	if shoot_timer > 0.00:
		shoot_timer-=rapid*delta
	
	if shoot_timer < 0.01 and energy > 0.00:
		var buster_shot_instance = buster_shot.instance()
		var buster_rotation = $SpringArm.get_rotation_degrees()
		buster_shot_instance.ignore_power = false
		buster_shot_instance.Owner = self
		buster_shot_instance.team = team
		buster_shot_instance.power = power
		buster_shot_instance.attack_strength = power
		buster_shot_instance.energy = energy
		buster_shot_instance.rapid = rapid
		buster_shot_instance.ranged = ranged
		buster_shot_instance.energy_drain = energy_drain
		buster_shot_instance.character = character
		buster_shot_instance.set_translation(get_translation())
		buster_shot_instance.rotation_degrees.y = buster_rotation.y
	#	buster_shot_instance.check_target(previous_target,target,character)
	#
	#	if not target == null:
	#		buster_shot_instance.auto_aim = 1
		$SFX/shoot_sfx.play()
		add_child(buster_shot_instance)
		print(buster_shot_instance.power)
		if not animtree == null:
			state_machine.start("shoot")
		
		
		print("Energy Left : "+str(energy))
		energy-=1
		shoot_timer = 1








	
	
	
func KO_Player():
	if trigger_lol_now == true and ko_timer < 6:
		$shield_area/lol.play()
		trigger_lol_now = false
		$"/root/MultiplayerGlobals".lol = false
	
	if head_hit == 0 and KO == 1:
		state_machine.stop()
		animtree.set("parameters/conditions/idle",false)
		animtree.set("parameters/conditions/running",false)
		animtree.set("parameters/conditions/recover",false)
		animtree.set("parameters/conditions/hit",false)
		animtree.set("parameters/conditions/head_hit",false)
		animtree.set("parameters/conditions/jumping",false)
		
		state_machine.start("ground_hit")
		KO = 2
	wait = 1
	
	state = "KO"
	recover = -9999
	pass
	
func respawn():
	if $"/root/MultiplayerGlobals".end_game == false:
		update_spawns()
	
	has_refractor = false
	held_refractors = 0
	if not animtree == null:
		animtree.set("parameters/conditions/running",false)
		animtree.set("parameters/conditions/start",false)
		animtree.set("parameters/conditions/hit",false)
		animtree.set("parameters/conditions/idle",true)
		animtree.set("parameters/conditions/on_floor",false)
		animtree.set("parameters/conditions/knockback",false)
		animtree.set("parameters/conditions/recover",false)
		animtree.set("parameters/conditions/ground_hit",false)
		animtree.set("parameters/conditions/jumping",false)
		animtree.set("parameters/conditions/fw_jumping",false)
		animtree.set("parameters/conditions/recover",false)
		animtree.set("parameters/conditions/back_hit",false)
		animtree.set("parameters/conditions/start",false)
		animtree.set("parameters/conditions/head_hit",false)
	
	
	fall_timer = 0
	can_shoot = true
	air_time = 1
	recover = 0
	ko_timer = 7
	KO = 0
	wait = 0
	state = "null"
	state2 = "null"
	life_shield = 1
	hp = maxhp
	on_the_brink = false
	knockback_defense = default_knockback_defense
	fire = false
	ice = false
	electric = false
	leak = false
	healing = false
	
	if not animtree == null:
		state_machine.start("idle")
	
	if team == 0 or team == 5:
		if $"/root/MultiplayerGlobals".digger_team_hp < 1 or $"/root/MultiplayerGlobals".carbon_team_hp < 1:
			print("Playing theme song")
	
	if team == 1 or team == 5:
		if $"/root/MultiplayerGlobals".pirate_team_hp < 1 or $"/root/MultiplayerGlobals".carbon_team_hp < 1:
			print("Playing theme song")
		pass
	
	if not attacker == null:
		if attacker.team == 4 and not attacker.team == team:
			$"/root/MultiplayerGlobals".system_team_score+=1
			attacker = null
			
	
	set_translation(spawn_point)
	bars = max_bars
	set_visible(true)
	has_spawned = true
	pass
	
	
	
	
	
	
func explode():
	hp = -10000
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
	if $"/root/MultiplayerGlobals".versus == true or $"/root/MultiplayerGlobals".eden_event == true:
		if team == 0:
			$"/root/MultiplayerGlobals".digger_team_hp-=15
		
		if team == 1:
			$"/root/MultiplayerGlobals".pirate_team_hp-=15
			
		if team == 5:
			$"/root/MultiplayerGlobals".carbon_team_hp-=15
	has_spawned = false
	recoil = 3
	gravity = default_gravity
	respawn_timer = 3
	
	
	
	
	


func _on_damage_check_area_entered(area):
	#Check if the AOE colliding is on your team or not
	if "team" in area and iframes == false:
		if not area.team == team and recoil < 0.01 and area.is_visible() == true: 
			if $"/root/MultiplayerGlobals".disable_knockdown == true:
				recoil = default_recoil
				if hp < 0.01:
					bars = 0
					hp = -99999
					state = "KO"
					KO = 1
					has_refractor = false
					held_refractors = 0
					grab_refractor = false
					use_door = false
			
			if "has_effects" in area:
				leak = area.leak
				electric = area.electric
				fire = area.fire
				ice = area.ice
				healing = area.healing
				status_length = 15
			
			if not state == "knockback" and not state == "knockback2" and KO == 0 and recover == 0: #Make sure none of these states are active and you aren't KOed.
				if "power" in area: #Check if the attacker has a damage value to satisfy the syntax.
					if "mob_type" in area: #check if area has the mob_type variable
						if area.mob_type == "car": #Check if said attacker is a car
							knockback_defense = -99 #Cars ignore knockback defense so set it to negative.
					if "Owner" in area:
						attacker = area.Owner
						print("Attacker is "+str(attacker))
					oncoming_damage = area.power #if the above checks work, set how much damage we will take
					hp-=oncoming_damage*armor #subtract HP but reduce damage taken by our armor multiplier
					#for instance an armor value of 0.75 reduces damage by 25%
			inside_enemy = 1 #tells the game we're still inside the enemy so it will
				#knock us out of it.
				
				#Play the hit sound effect if it is valid.
			if not $SFX/hit_sfx.get_stream() == null:
				$SFX/hit_sfx.play()
				
				
				
			
			if not is_on_floor(): #Kinda self explantory checks if you're in the air
				hit_timer = default_hit_timer
				iframes = true
				state = "knockback" #Being hit in the air bypasses knockback defense.
				wait = 1 # Prevent the player from performing actions while in this state.

			#Activate the hit animation if on the ground.
			if is_on_floor():
				if not state_machine == null and is_network_master():
					animtree.set("parameters/conditions/idle",false)
					animtree.set("parameters/conditions/running",false)
					state_machine.stop()
					state_machine.start("idle")
					state_machine.travel("hit")
				hit_timer = default_hit_timer
				state = "hit"
				wait = 1
			print("A enemy has hit you!") # <=== tells us if we're inside the enemy collider.



func _on_damage_check_area_exited(area):
	if not area.team == team and area.is_visible() == true:
		inside_enemy = 0
		if iframes == false:
			if not state == "knockback" and not state == "knockback2" and recover == 0:
				
				if not is_on_floor() and recoil < 0.01:
					hit_timer = default_hit_timer
					iframes = true
					state = "knockback"
					wait = 1
				
				if is_on_floor() and recoil < 0.01:
					if $"/root/MultiplayerGlobals".disable_knockdown == true:
						recoil = default_recoil
					
					if not state_machine == null and is_network_master():
						animtree.set("parameters/conditions/idle",false)
						animtree.set("parameters/conditions/running",false)
						state_machine.stop()
						state_machine.start("idle")
						state_machine.travel("hit")
					hit_timer = default_hit_timer
					state = "hit"
					knockback_defense-=0.25*knockback_armor
					wait = 1
			print("You escaped!")
	pass # Replace with function body.

func _on_damage_check_body_entered(body):
	#Check if the body colliding is on your team or not
	if body is Base_Enemy_Mob and not body.team == team and body.is_visible() == true and iframes == false: 
		if $"/root/MultiplayerGlobals".disable_knockdown == true and recoil < 0.01:
			recoil = default_recoil
			if hp < 0.01:
				bars = 0
				hp = -99999
				state = "KO"
				KO = 1
				has_refractor = false
				held_refractors = 0
				grab_refractor = false
				use_door = false
		
		if "has_effects" in body:
			if body.leak == true or body.fire == true or body.ice == true or body.electric == true or body.healing == true:
				leak = body.leak
				electric = body.electric
				fire = body.fire
				ice = body.ice
				healing = body.healing
				status_length = 15
			
			if body.cause_leak == true or body.cause_fire == true or body.cause_ice == true or body.cause_electric == true or body.cause_healing == true:
				leak = body.cause_leak
				electric = body.cause_electric
				fire = body.cause_fire
				ice = body.cause_ice
				healing = body.cause_healing
				status_length = 15
		
		if recoil < 0.01 and KO == 0 and not state == "knockback" and recover == 0: #Make sure none of these states are active and you aren't KOed.
			if "power" in body: #Check if the attacker has a damage value to satisfy the syntax.
				if body is Cars or body is Vehicles: #Check if said attacker is a car
					knockback_defense = -99 #Cars ignore knockback defense so set it to negative.
				oncoming_damage = body.power #if the above checks work, set how much damage we will take
				hp-=oncoming_damage*armor #subtract HP but reduce damage taken by our armor multiplier.
		inside_enemy = 1 #tells the game we're still inside the enemy so it will
			#knock us out of it.
			
		if "Owner" in body:
			attacker = body.Owner
			print("Attacker is "+str(attacker))
		
		#Play the hit sound effect if it is valid.
		if not $SFX/hit_sfx.get_stream() == null:
			$SFX/hit_sfx.play()
		
		
		
		
		if not is_on_floor(): #Kinda self explantory checks if you're in the air
			hit_timer = default_hit_timer
			iframes = true
			state = "knockback" #Being hit in the air bypasses knockback defense.
			wait = 1 # Prevent the player from performing actions while in this state.

		#Activate the hit animation if on the ground.
		if is_on_floor():
			if not state_machine == null and is_network_master():
				animtree.set("parameters/conditions/idle",false)
				animtree.set("parameters/conditions/running",false)
				state_machine.stop()
				state_machine.start("idle")
				state_machine.travel("hit")
			hit_timer = default_hit_timer
			state = "hit"
			wait = 1
		print("A enemy body has hit you!") # <=== tells us if we're inside the enemy collider.
	pass # Replace with function body.

#Smaller version of body_entered, retriggers the knockback physics 
#if inside enemy's collider
func _on_damage_check_body_exited(body):
	if body is Base_Enemy_Mob and not body.team == team and body.is_visible() == true:
		inside_enemy = 0
		if iframes == false:
			if not is_on_floor() and recoil < 0.01:
				hit_timer = default_hit_timer
				iframes = true
				state = "knockback"
				wait = 1
			
			if is_on_floor() and recoil < 0.01 and recover == 0 and not state == "knockback":
				if not state_machine == null and iframes == false and is_network_master():
					animtree.set("parameters/conditions/idle",false)
					animtree.set("parameters/conditions/running",false)
					state_machine.stop()
					state_machine.start("idle")
					state_machine.travel("hit")
				hit_timer = default_hit_timer
				state = "hit"
				knockback_defense-=0.25*knockback_armor
				wait = 1
			print("You escaped!") # <=== only for debugging purpose tells us 
		#if we exit the enemy collider
		
		#Old Deprecated damage function, still used for reaverbots, but players don't need this anymore,
		#it's mainly here for reference.
func check_damage(oncoming_player_damage,lul):
	pass
#	if life_shield == -99:
#		knockback_defense = -99
#		wait = 1
#
#	hp-=oncoming_player_damage*armor
#
#	if not $SFX/hit_sfx.get_stream() == null:
#		$SFX/hit_sfx.play()
#
#	if not is_on_floor():
#		hit_timer = default_hit_timer
#		state = "knockback"
#		wait = 1
#
#
#	if is_on_floor():
#		if not state_machine == null:
#			animtree.set("parameters/conditions/idle",false)
#			animtree.set("parameters/conditions/running",false)
#			state_machine.stop()
#			state_machine.start("idle")
#			state_machine.travel("hit")
#		hit_timer = default_hit_timer
#		state = "hit"
#		knockback_defense-=1
#		wait = 1


#Chooses a random spawn point before respawning, I still need to comment some more stuff here.
func update_spawns():
	
	
	if $"/root/MultiplayerGlobals".spawn_node.empty() == true:
		spawn_point = get_global_transform().origin
			
	
	if $"/root/MultiplayerGlobals".free_roam == false and $"/root/MultiplayerGlobals".end_game == false:
		if team == 0:
			if not $"/root/MultiplayerGlobals".digger_spawn_node.empty() == true:
				spawn_number = randi()%$"/root/MultiplayerGlobals".digger_spawn_node.size()
				
				if spawn_number > $"/root/MultiplayerGlobals".digger_spawn_node.size():
					spawn_number = 0
				
				if not $"/root/MultiplayerGlobals".digger_spawn_node[spawn_number] == null:
					spawn_point = $"/root/MultiplayerGlobals".digger_spawn_node[spawn_number].get_global_transform().origin
				
				
				
		if team == 1:
			if not $"/root/MultiplayerGlobals".pirate_spawn_node.empty() == true:
				spawn_number = randi()%$"/root/MultiplayerGlobals".pirate_spawn_node.size()
				
				if spawn_number > $"/root/MultiplayerGlobals".pirate_spawn_node.size():
					spawn_number = 0
				
				if not $"/root/MultiplayerGlobals".pirate_spawn_node[spawn_number] == null:
					spawn_point = $"/root/MultiplayerGlobals".pirate_spawn_node[spawn_number].get_global_transform().origin
					
					
		if team == 4:
			if not $"/root/MultiplayerGlobals".system_spawn_node.empty() == true:
				spawn_number = randi()%$"/root/MultiplayerGlobals".system_spawn_node.size()
				
				if spawn_number > $"/root/MultiplayerGlobals".system_spawn_node.size():
					spawn_number = 0
				
				if not $"/root/MultiplayerGlobals".system_spawn_node[spawn_number] == null:
					spawn_point = $"/root/MultiplayerGlobals".system_spawn_node[spawn_number].get_global_transform().origin











	if $"/root/MultiplayerGlobals".free_roam == true:
		if not $"/root/MultiplayerGlobals".spawn_node.empty() == true:
			spawn_number = randi()%$"/root/MultiplayerGlobals".spawn_node.size()
			
			if spawn_number > $"/root/MultiplayerGlobals".spawn_node.size():
				spawn_number = 0
			
			if not $"/root/MultiplayerGlobals".spawn_node[spawn_number] == null:
				spawn_point = $"/root/MultiplayerGlobals".spawn_node[spawn_number].get_global_transform().origin
	
	pass
	
	

#Shield arm block function, reminder to add more comments here as well.
func _on_shield_area_body_entered(body):
	print("Shield has collided!")
	if not body.team == team and $shield_area.is_visible() == true:
		$shield_area/shield_sfx.play()
		if body.is_in_group("blocked_by_shield"):
			if body.has_method("remove_me"):
				body.remove_me()
				
			if body.has_method("explode"):
				body.explode()
				
			if not body.has_method("explode") and not body.has_method("remove_me"):
				body.queue_free()
	pass # Replace with function body.


func _on_shield_area_body_exited(body):
	print("body has left the shield!")
	pass # Replace with function body.



	
	
	
	
func swap_special_weapon():
	special_weapon = swap_weapon
	special_weapon_energy = max_special_weapon_energy
	$SFX/grab_zenny_sfx.play()
	
	pass

func _free_if_orphaned():
	print("removing players...")
	queue_free()
	
	
func _remove_me():
	print("removing players...")
	queue_free()



func watch_reaverbot():
	if is_network_master():
		watching_reaverbot = true
		wait = 1
		can_shoot = false
		old_springarm_parent = self
		
		new_parent = $"/root/MultiplayerGlobals".mob_array[reaver_selection]
		if not new_parent == null:
			
			if watching_reaverbot == true and controlling_reaverbot == false:
				if not gui_node == null:
					$GUI_Node.watching = true
				
				if new_parent.is_implemented == false:
					if not gui_node == null:
						$GUI_Node.not_implmented_yet = true
					
				if new_parent.is_implemented == true:
					if not gui_node == null:
						$GUI_Node.not_implmented_yet = false
					
			if watching_reaverbot == true and controlling_reaverbot == true:
				if not gui_node == null:
					$GUI_Node.not_implmented_yet = false
					$GUI_Node.watching = false
				
				
				
		_SpringArm.spring_arm_target = new_parent
		
				
		
		if team == 4 and controlling_reaverbot == false:
			if Input.is_action_just_pressed("reaverbot_camera_left"+p_text):
				if reaver_selection > 0:
					reaver_selection-=1
					
			if Input.is_action_just_pressed("reaverbot_camera_right"+p_text):
				if reaver_selection < $"/root/MultiplayerGlobals".mob_array.size()-1:
					reaver_selection+=1
					
		if Input.is_action_just_pressed("jump"+p_text) and new_parent.is_implemented == true and new_parent.player_control == false:
			if controlling_reaverbot == false:
				new_parent.p_text = p_text
				new_parent.ai_mode = 9999
				new_parent.player_control = true
				new_parent.remote_controller = self
				new_parent.player_camera = _SpringArm
				controlling_reaverbot = true
			pass
		
		if Input.is_action_just_pressed("select"+p_text):
			if controlling_reaverbot == false:
				watching_reaverbot = false
				wait = 0
				can_shoot = true
			
			
			if controlling_reaverbot == true:
				new_parent.up = 0
				new_parent._velocity.z = 0
				new_parent._velocity.x = 0
				new_parent.p_text = "null"
				new_parent.player_control = false
	#			new_parent.player_controller = null
				new_parent.ai_mode = new_parent.default_ai_mode
				controlling_reaverbot = false
			
			
#	_SpringArm.parent = new_parent
#	remove_child(_SpringArm)
#	new_parent.add_child(_SpringArm)
	pass






func _on_team_interaction_area_area_entered(area):
	if area.is_in_group("terminal") and area.team == team:
		near_team_terminal = true
		print("You are near a terminal...")
		pass


func _on_team_interaction_area_area_exited(area):
	if area.is_in_group("terminal") and area.team == team:
		near_team_terminal = false
		print("You left a terminal...")
		pass


















#The fastest netsync important physics and gameplay data should be sent sent here.
func net_sync():
#	print("Network Master is #"+str(get_network_master()))
#	print(str(get_node_or_null("model/"+current_character).animplayer.get_current_animation()))
#	print("Current animation is "+str(animation_data))
	if $"/root/MultiplayerGlobals".time_limit_seconds > 1 and $"/root/MultiplayerGlobals".time_limit_minutes < 1:
		update_spawns()
	
	if is_network_master():
		rset_unreliable("puppet_position",get_global_transform())
		rset_unreliable("puppet_velocity",_velocity)
		rset_unreliable("puppet_rotation_degrees",$model.get_rotation_degrees())
		rset_unreliable("puppet_on_floor",is_on_floor())
		rset("puppet_use_door",use_door)
		rset_unreliable("puppet_cam_rotation",_SpringArm.get_rotation_degrees())
#		print(get_network_master())
#		rset_unreliable("puppet_state",state)
#		rset_unreliable("puppet_state2",state2)
	pass # Replace with function body.


#The 2nd fastest net sync gameplay data such as items and such can be set here or animation states
func net_sync2():
	if is_network_master():
		rset_unreliable("puppet_refractor_icon",$refractor_icon.is_visible())
	#	rset_unreliable("puppet_ko",hp)
		rset_unreliable("puppet_is_firing",is_firing)
		rset_unreliable("puppet_animation_state",current_animation)
		rset_unreliable("puppet_animation",animation_data)
		if name_set == false:
			rset("puppet_character",current_character)
		pass




#The slowest netsync, this should only be used for static variables like HP score or otherwise non 
#physics related task, player objects do not currently use this yet,-
#but will eventually for less important data like items quest status and such.
func net_sync3():
	if is_network_master():
		rset_unreliable("puppet_team",team)
		rset_unreliable("puppet_nick",nick)
		rset_unreliable("puppet_fire",fire)
		rset_unreliable("puppet_status_timer",status_length)
	pass







func puppet_position_set(newvalue) -> void:
	if not is_network_master():
		var new_transform
		scale = default_scale
#		set_global_transform(get_global_transform().interpolate_with(new_transform, 0.50))
		new_transform = newvalue
		set_global_transform(get_global_transform().interpolate_with(new_transform, 0.35))
		
		rotation.z = 0
		rotation.x = 0
	pass

func puppet_animation_set(newvalue2) -> void:
	if not is_network_master():
		animation_data = newvalue2
#		print("recieved data is : "+str(newvalue2))
		pass
	pass

func puppet_velocity_set(newvalue3):
	puppet_velocity = newvalue3
	_velocity = puppet_velocity
	pass

func puppet_rotation_set(newvalue4):
	puppet_rotation_degrees = newvalue4
	$model.set_rotation_degrees(puppet_rotation_degrees)
	pass

func puppet_on_floor_set(newbool):
	on_floor = newbool
#	print("Puppet is on floor = "+str(on_floor))
	pass

func puppet_character_set(newcharacter):
	current_character = newcharacter
#	print(str(newcharacter))
	if character_set == false and not current_character == "null" and $"/root/MultiplayerGlobals".offline_mode == false:
		_model.update_character(newcharacter)
		character_set = true
	pass


func puppet_use_door_set(newdoor):
	use_door = newdoor
	pass



func puppet_refractor_icon_set(new_icon):
	$refractor_icon.set_visible(new_icon)
	pass


func puppet_team_set(newteam):
	team = newteam

func puppet_ko_set(newko):
	KO_check = newko
	pass
	

func puppet_is_firing_set(newfire):
	if not is_network_master():
		is_firing = newfire
#		print("is firing == "+str(newfire))
	pass




func puppet_shoot_timer_set(newtimer):
#	if not is_network_master():
#		shoot_timer = newtimer
	pass

func puppet_input_timer_set(newtimer2):
#	if not is_network_master():
#		input_timer = newtimer2
	pass


func puppet_cam_rotation_set(newrotation):
	if not is_network_master():
		_SpringArm.set_rotation_degrees(newrotation)
	pass



func puppet_state_set(newvalue5):
	pup_anim_state = newvalue5
	pass

func puppet_state2_set(newvalue6):
	pup_anim_state2 = newvalue6
	pass

func puppet_animation_state_set(newanim):
	animation_to_use = newanim
	pass


func puppet_nick_set(newnick):
	if not is_network_master():
		nick = newnick
		$"/root/MultiplayerGlobals".has_joined_name = newnick
	pass



func puppet_fire_set(newfire):
	if not is_network_master():
		print(newfire)
		fire = newfire
		if newfire == true:
			$model/fire_particles.set_visible(true)
			$model/fire_particles.set_emitting(true)
			
		if newfire == false:
			$model/fire_particles.set_visible(false)
			$model/fire_particles.set_emitting(false)
			
	pass


func puppet_status_timer_set(newstatus):
	if not is_network_master():
		status_length = newstatus
	pass



