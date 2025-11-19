extends default_enemy
class_name Base_Sharukurusu
var lake_tex = load("res://data/Assets/lake_sharu_tex.png")
export var default_tex = preload("res://data/Assets/sharukurusu_red_tex.png")

var child_node = null
var anim_node = null
var anim_pos = 0
var current_anim = null
var idle_animation = "anim_000"
var run_animation = "anim_002"
var walk_animation = "anim_001"
var jump_animation = "anim_006"
var miss_animation = "anim_005"
var ram_animation = "anim_004"
var stab_animation = "anim_003"
var stare_timer = 0.25
var stab = false
var ram = false
var ram_wait = 1
var turn_wait = 0
var attack_timer = 1
var jump_wait = 2
var default_rotation = Vector3()
var current_material = null
export var lake_sharukurusu = false
var jump_delay = 1
var has_effects = true
export var CTR_only = false
var debug_timer = 0.5
var detection_ray = null
var what_i_see = null
var what_i_see_pos = Vector3(0,0,0)
var dont_use_this = false
export var detection_ray_name = "check_for_player"
var armor_material = null
var current_alpha = 1
var ai_move_direction := Vector3.ZERO
var run = false
var cloaking = false
var inside_enemy = 0
var previous_damage = 0




func _ready():
	turn_speed = 0.1
	is_implemented = true
	armor_material = $model/Skeleton/Mesh_0.get_active_material(0)
	armor_material.albedo_texture = default_tex
	
	default_z_length = -60
	detection_ray = get_node_or_null("model/"+detection_ray_name)
	
	if CTR_only == true and not $"/root/MultiplayerGlobals".gamemode == "CTR":
		queue_free()
	
	if use_global_respawn_timer == true:
		default_respawn_timer = $"/root/MultiplayerGlobals".mob_respawn_timer
	else:
		respawn_timer = default_respawn_timer
		
	
	current_material = $model/Skeleton/Mesh_0.get_active_material(0)
	
	#Patrolling or guarding Sharukurusu with this value will be invisible until they're
	# close enough to ram you.
	if lake_sharukurusu == true:
		pass
#		current_material.set_albedo(red_texture)
	
	gravity = default_gravity
	spawn_point = get_global_transform().origin
	default_rotation = get_rotation_degrees()
	set_rotation_degrees(default_rotation)
	team = 4
	power = 12
	jump_strength = jump_strength*1.25
	scale = default_scale
	team = default_team
	child_node = get_node_or_null("sight_check")
	default_speed = -256
	speed = default_speed
	up = 0
	state = "null"
	
	#Used for enemies, 0 is roam, 1 is guard, 2 is alert 3 is Searching #4 think #5 chase
	ai_mode = default_ai_mode 
	
	
	anim_node = get_node_or_null("AnimationPlayer")
	if not anim_node == null:
		if not ai_mode == 1:
			anim_node.play(walk_animation)
			
		if ai_mode == 1:
			anim_node.play(idle_animation)
			
			
		anim_pos = anim_node.get_current_animation_position()


func _process(delta):
	
#	if net_sync_timer > 0.00:
#		net_sync_timer-=1*delta
#
#	if net_sync_timer < 0.01:
#		if $"/root/MultiplayerGlobals".end_game == false:
#			net_sync()
#		net_sync_timer = 0.024

	ai_mode2 = ai_mode
	
	if explode_now == true or explode_now2 == true:
		explode()
	
	if not target == null:
		$"/root/Groups".party_target[my_group_number] = target
	
	
	if inside_enemy == 1:
		hp-=previous_damage*delta
		$sharu_hit_sfx.play()
		pass
	
	if Input.is_action_just_pressed("hit_the_player"):
		set_rotation_degrees(default_rotation)
		set_translation(spawn_point)
	
	if lake_sharukurusu == true:
		if ai_mode == 9999:
			armor_material.set_albedo(Color(1,1,1,current_alpha))
			
			player_camera.rotation_degrees.x = -6.847271
			if cloaking == true:
				if current_alpha > 0.00:
					current_alpha-=2.5*delta
					
			if cloaking == false:
				if current_alpha < 1.00:
					current_alpha+=2.5*delta
			
			
			if Input.is_action_just_pressed("special"+p_text) and cloaking == false:
				cloaking = true
			
			if Input.is_action_just_released("special"+p_text):
				cloaking = false
		
		
		if not ai_mode == 9999:
			armor_material.set_albedo(Color(1,1,1,current_alpha))
			if ai_mode == 2 or ai_mode == 1 or ai_mode == 0:
				if current_alpha > 0.00:
					current_alpha-=2.5*delta
					
			if not target == null:
				pass
			
			if ram == true:
				current_alpha+=2.5*delta
				if current_alpha > 0.99:
					current_alpha = 1
				
			if ram == false and not ai_mode == 5:
				current_alpha-=2.5*delta
				if current_alpha < 0.01:
					current_alpha = 0.00
			
			if current_anim == walk_animation:
				current_alpha-=2.5*delta
				if current_alpha < 0.01:
					current_alpha = 0.00
					
			if current_anim == run_animation:
				current_alpha+=2.5*delta
				if current_alpha > 0.99:
					current_alpha = 1.00
					
					
	
	if not what_i_see == null:
		what_i_see_pos = what_i_see.get_global_transform().origin
#	if debug_timer > 0.00:
#		debug_timer-=1*delta
#
#	if debug_timer < 0.01:
#		print(respawn_timer)
#		debug_timer = 0.5
	
	
	if jump_delay > 0.00:
		jump_delay-=1*delta
	
	if jump_wait > 0.00:
		jump_wait-=1*delta
	
	if hp < 1 and is_visible() == true:
		explode_now = true
		explode_now2 = true
		explode()
		set_visible(false)
	
	if is_visible() == false:
		target = null
		previous_target = null
		ai_mode = 99
		_velocity.x = 0
		_velocity.y = 0
		_velocity.z = 0
		
	
	
	
	if respawn_timer > 0.00 and has_spawned == false:
		respawn_timer-=1*delta
	
	if respawn_timer < 0.01:
		respawn()
		
	
	if ai_mode == 1:
		up = 0
		speed = 0
		_velocity.x = 0
		_velocity.y = 0
		if is_on_floor() and not current_anim == idle_animation:
			anim_node.play(idle_animation)
	
	if turn_wait > 0.00:
		turn_wait-=1*delta
	
	current_anim = anim_node.get_current_animation()
	#Save the animation position in case we need effects based on animations
	#or other animation timings.
	if not anim_node == null:
		anim_pos = anim_node.get_current_animation_position()
	
	if current_anim == walk_animation and is_visible() == true:
		if anim_pos > 0.3505 and anim_pos < 0.3595:
			if $sharu_walk_sfx.is_playing() == false:
				$sharu_walk_sfx.play()
				pass
		
		if anim_pos > 0.8 and anim_pos < 0.875:
			if $sharu_walk_sfx2.is_playing() == false:
				$sharu_walk_sfx2.play()
				
				
	if current_anim == run_animation and is_visible() == true:
		if anim_pos > 0.1805 and anim_pos < 0.1885:
			if $sharu_walk_sfx.is_playing() == false:
				$sharu_walk_sfx.play()
				pass
		
		if anim_pos > 0.4505 and anim_pos < 0.4595:
			if $sharu_walk_sfx2.is_playing() == false:
				$sharu_walk_sfx2.play()
				
	
	
	if not target == null:
		if "hp" in target and "ko" in target:
			if target.hp < 1 and not target.KO == 0:
				target = null
				previous_target = null
				aggro_mode = 0
				ai_mode = default_ai_mode
				pass
		pass
	
	#AI's current mode used for enemies, 0 is roam, 1 is guard, 2 is alert 3 is Searching,
	#you can also define your own modes here, just use empty value 65k is the likely limit
	#each mob has their own separate ai_mode variable so go crazy if you want.
	if ai_mode == 3:
		up = 1
		
	pass
	
func _physics_process(delta):
	if ai_mode == 9999 and player_control == true and not remote_controller == null:
		turn_speed = 0.03
		
		if Input.is_action_just_pressed("use_door"+p_text):
			run = true
		
		if Input.is_action_just_pressed("fire"+p_text):
			ram = true
			attack_timer = 1
			anim_node.play(ram_animation)
			
		if Input.is_action_just_pressed("jump"+p_text) and ram == false:
			if not current_anim == jump_animation and is_on_floor():
				anim_node.play(jump_animation)
				jump = 1
				$sharu_jump_sfx.play()
				jump_wait = 2
			
		
		
		if run == false:
			speed = default_speed
		
		if run == true:
			speed = default_speed*8
		
		
		
		#Sharukurusu player controls
		if Input.is_action_pressed("up"+p_text):
			up = 1
			
			if is_on_floor():
				if run == false and stab == false and ram == false:
					anim_node.play(walk_animation)
				
				if run == true and stab == false and ram == false:
					anim_node.play(run_animation)
		
		
		if Input.is_action_just_released("up"+p_text):
			up = 0
			if is_on_floor():
				_velocity.z = 0
				_velocity.x = 0
		
		if up == 0:
			if not current_anim == idle_animation and is_on_floor():
				anim_node.play(idle_animation)
				_velocity.x = 0
				_velocity.z = 0
		
		if Input.is_action_pressed("turn_right"+p_text):
			left = 1
			right = 0
			
		if Input.is_action_pressed("turn_left"+p_text):
			left = 0
			right = 1
			
#		if Input.is_action_pressed("right"+p_text):
#			left = 1
#			right = 0
#
#		if Input.is_action_pressed("left"+p_text):
#			left = 0
#			right = 1
			
			
		if Input.is_action_just_released("turn_right"+p_text):
			left = 0
	
		if Input.is_action_just_released("turn_left"+p_text):
			right = 0
			
			
		if Input.is_action_just_released("right"+p_text):
			left = 0
	
		if Input.is_action_just_released("left"+p_text):
			right = 0
			
		
		pass
	
	
	if not detection_ray == null and not ai_mode == 9999:
		if not what_i_see == null:
			detection_ray.look_at(Vector3(what_i_see_pos.x,what_i_see_pos.y+0.65,what_i_see_pos.z),Vector3.UP)
			detection_ray.set_cast_to(Vector3(0,0,z_length))
			
			if detection_ray.is_colliding() == true:
				var object = detection_ray.get_collider()
				if object is Player and is_visible() == true:
					sight_timer = 0
					if not team == object.team:
						if ai_mode == 1:
							default_ai_mode = 0
						use_door = false
						print("Target Sighted : "+object.character+"!")
						sight_timer = 99999
						if "alert_mode" in object:
							if object.alert_mode == false:
								object.alert_mode = true
								object.start_alert_sfx = false

						if "spotted" in object:
							object.spotted = true

						if not ai_mode == 5 and not ai_mode == 2:
							ai_mode = 4

						if target == null:
							target = object
							$"/root/Groups".party_target[my_group_number] = object
						
						if previous_target == null:
							previous_target = object
				
				
######End of Player Check######
				#Wall Check
				if object is StaticBody:
					if z_length > -0.07:
						z_length = -0.07
						
					z_length = -1
			else:
				z_length -=25*delta
				if z_length < default_z_length:
					z_length = -default_z_length
				pass
			
			
#			print("raypoint is "+str(detection_ray.get_collider()))
#			print("Ray is Collidng = "+str(detection_ray.is_colliding()))
	
	
	if current_anim == ram_animation:
		$stab_hitbox.scale = Vector3(1,1,1)
		
	if not current_anim == ram_animation:
		$stab_hitbox.scale = Vector3(0.01,0.01,0.01)
		
	if attack_timer > 0.00:
		attack_timer-=1*delta
	
	if attack_timer < 0.01:
		$stab_hitbox.team = team
		$stab_hitbox.power = power
		if stab == true or ram == true:
			stab = false
			ram = false
			run = false
	
	if is_on_floor():
		jump_delay = 1
	
	if not is_on_floor():
		if not current_anim == jump_animation:
			anim_node.play(jump_animation)
		jump = 0
	
	if $jump_check.is_colliding() == true and is_on_floor() and not ai_mode == 9999:
		if not ai_mode == 5 and turn_wait < 0.01:
			rotate_y(90)
			turn_wait = 0.5
			
		if ai_mode == 5 and ram == false:
			if jump_wait < 0.01:
				if not current_anim == jump_animation:
					anim_node.play(jump_animation)
					jump = 1
					$sharu_jump_sfx.play()
					jump_wait = 2
				
		pass
	
	if target == null and previous_target == null:
		if not ai_mode == default_ai_mode:
			if not ai_mode == 9999:
				rotate_y(1*delta)
	
	if ai_mode == 2 and is_on_floor():
		if attack_timer < 0.01:
			ai_mode = 5
			attack_timer = 2
		
		if not target == null and not previous_target == null and not ai_mode == 9999:
			if stab == false and ram == false:
				speed = default_speed
				anim_node.play(walk_animation)
				up = 1
				
				follow2(delta)
	
	if ai_mode == 0:
		speed = default_speed
		if not current_anim == walk_animation:
			anim_node.play(walk_animation)
		roam()
		
	
	if ai_mode == 4:
		if not anim_node.get_current_animation() == idle_animation:
			anim_node.play(idle_animation)
		
		if stare_timer > 0.00 and ai_mode == 4:
			stare_timer-=1*delta
			up = 0
			left = 0
			right = 0
			down = 0
			speed = 0
			_velocity.x = 0
			_velocity.z = 0
			
		if stare_timer < 0.01:
			stare_timer = 0.25
			ai_mode = 5
			
	
	
	if ai_mode == 5:
		speed = default_speed*8
		up = 1
		if ram == false and stab == false and is_on_floor():
			anim_node.play(run_animation)
		
		if jump_delay > 0.01 and ram == false and stab == false:
			follow2(delta)
			
		if ram == true:
			attack_timer = 2
			anim_node.play(ram_animation)
	
	


func _on_sight_check_body_entered(body):
	if body is Player and not body.team == team and not ai_mode == 9999:
		what_i_see = body
		z_length = -2
		
		if not detection_ray == null:
			detection_ray.set_enabled(true)
	pass # Replace with function body.


func _on_sight_check_body_exited(body):
	if not body.team == team  and not ai_mode == 9999:
		what_i_see = null
		$"/root/Groups".party_target[my_group_number] = null
	detection_ray.set_rotation_degrees(Vector3(0,-180,0))
	
	if dont_use_this == false and not ai_mode == 9999:
		if body is Player and not team == body.team:
			if not detection_ray == null:
				detection_ray.set_enabled(false)
			stab = false
			ram = false
			
			if stab == false and ram == false and not target == null:
				ai_mode = 2
				attack_timer = 2
				
			if stab == false and ram == false and target == null:
				ai_mode = default_ai_mode
				attack_timer = 2
			
			if not team == body.team:
				if "alert_mode" in body:
					body.alert_mode = false
					body.start_alert_sfx = true
				
				if $"/root/MultiplayerGlobals".reaverbots_can_use_doors == true:
					use_door = true
		#		target = null
				sight_timer = 5
				if not target == null:
					ai_mode = 2
				print("Lost Sight of : "+body.character+"!")
		
	pass # Replace with function body.




	


func _on_ram_check_body_entered(body):
	if body is Player and is_visible() == true and not ai_mode == 9999:
		if not body.team == team:
			if is_on_floor():
#				ai_mode = 6
				attack_timer = 2
				ram = true
	pass # Replace with function body.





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
	has_spawned = false
	gravity = default_gravity
	set_visible(false)
	ai_mode = 99
	speed = 0
	_velocity.x = 0
	_velocity.y = 0
	_velocity.z = 0
	stab = false
	ram = false
	jump = 0
	left = 0
	up = 0
	right = 0
	down = 0
	target = null
	detection_ray.set_enabled(false)
	explode_now = false
	explode_now2 = false

func respawn():
	target = null
	set_rotation_degrees(default_rotation)
	set_translation(spawn_point)
	hp = maxhp
	set_visible(true)
	default_ai_mode = spawn_ai_mode
	ai_mode = default_ai_mode
	respawn_timer = default_respawn_timer
	has_spawned = true
	detection_ray.set_enabled(false)
	aggro_mode = 0
	pass



func _on_check_damage_area_entered(area):
	if is_visible() == true:
		print(str(area)+" has collided")
		var area_parent = area.get_parent()
		if not area_parent == null:
			if ai_mode == 0:
				if "Owner" in area_parent:
					target = area_parent.Owner
					ai_mode = 2
			
			if "team" in area_parent:
				if not area_parent.team == team:
					$sharu_hit_sfx.play()
					hp-=area_parent.power*2
					
			if "dps" in area:
				if "power" in area:
					previous_damage = area.power
					inside_enemy = 1
					
		pass # Replace with function body.


func _on_check_damage_area_exited(area):
	inside_enemy = 0
	pass # Replace with function body.











