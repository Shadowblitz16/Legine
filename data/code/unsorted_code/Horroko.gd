extends default_enemy
class_name Base_Horroko

var child_node = null
var anim_node = null
var anim_pos = 0
var current_anim = null
var in_range = false
var react_time = 1
var phase = 0
var walk_animation = "anim_001"
var shoot_animation = "anim_018"
var hit_animation = "anim_005"
var idle_animation = "anim_000"
var collider = null
var attacking = false
var locked_on = false
var current_material = null
var red_texture = preload("res://data/Assets/Red_Horroko.PNG")
var inside_enemy = 0
var previous_damage = 0
export var red_horroko = false

export var launcher_ammo = preload("res://data/Assets/models/entities/buster/buster_shot1.tscn")





func _ready():
	spawn_point = get_global_transform().origin
	current_material = $model/Skeleton/Mesh_0.get_active_material(0)
	print(current_material)
	if red_horroko == true:
		current_material.set_texture(0,red_texture)
		
	team = default_team
	power = 10
	ranged = 8
	rapid = 10
	energy = 10
	
	team = default_team
	child_node = get_node_or_null("sight_check")
	default_speed = -64
	speed = -64
	up = 0
	turn_speed = 0.05
	state = "null"
	
	#Used for enemies, 0 is roam, 1 is guard, 2 is alert 3 is Searching #4 think #5 chase
	ai_mode = default_ai_mode 
	
	anim_node = get_node_or_null("AnimationPlayer")
	if not anim_node == null:
		anim_node.play(walk_animation)
		anim_pos = anim_node.get_current_animation_position()


func _process(delta):
	
#	if net_sync_timer > 0.00:
#		net_sync_timer-=1*delta
#
#	if net_sync_timer < 0.01:
#		if $"/root/MultiplayerGlobals".end_game == false:
#			net_sync()
#		net_sync_timer = 0.024
	
	
	if explode_now == true or explode_now2 == true:
		explode()
	
	
	if inside_enemy == 1:
		hp-=previous_damage*delta
		$SFX/hit_sfx.play()
		pass
	
	
	if respawn_timer > 0.00 and has_spawned == false:
		respawn_timer-=1*delta
	
	if respawn_timer < 0.01:
		respawn()
	
	
	if hp < 0.01 and has_spawned == true:
		explode_now = true
		explode_now2 = true
		explode()
	
	if target == null and $aim_ray.is_enabled() == true:
		locked_on = false
		$aim_ray.set_enabled(false)
		
	if not target == null and $aim_ray.is_enabled() == false:
		$aim_ray.set_enabled(true)
	
	
	#Save the animation position in case we need effects based on animations
	#or other animation timings.
	if not anim_node == null:
		anim_pos = anim_node.get_current_animation_position()
	
	
	if not anim_node.get_current_animation() == shoot_animation and react_time > 0.00:
		anim_node.play(walk_animation)
		pass
	
	if not target == null:
		if "hp" in target and "ko" in target:
			if target.hp < 1 and not target.KO == 0:
				target = null
				previous_target = null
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
	if anim_node.get_current_animation() == shoot_animation:
		_velocity.x = 0.00
		_velocity.z = 0.00
		up = 0
	
	if not ai_mode == 1 and not ai_mode == 2 and attacking == false:
		anim_node.play(walk_animation)
	
	if react_time > 0.01:
		react_time-=1*delta
	
	if $aim_ray.is_colliding() and is_visible() == true:
		collider = $aim_ray.get_collider()
		if not target == null:
			if collider == target:
				if react_time < 0.01:
					in_range = true
					attacking = true
					launcher(delta)
					react_time = 2
					locked_on = true
					
					
	if locked_on == true:
		if not target == null:
			if collider == target:
				if react_time < 0.01:
					in_range = true
					attacking = true
					launcher(delta)
					react_time = 2
					
		pass
	pass


func _on_sight_check_body_entered(body):
	if body is Player:
		if not team == body.team:
			use_door = false
			print("Target Sighted : "+body.character+"!")
			sight_timer = 99999
			if "alert_mode" in body:
				body.alert_mode = true
				if body.alert_mode == true:
					body.start_alert_sfx = false
			
			if "spotted" in body:
				body.spotted = true
			ai_mode = 2
			
			if target == null:
				target = body
				up = 1
			
			if previous_target == null:
				previous_target = body
	pass # Replace with function body.


func _on_sight_check_body_exited(body):
	if body is Player:
		if not team == body.team:
			if "alert_mode" in body:
				body.alert_mode = false
				body.start_alert_sfx = true
			
			if $"/root/MultiplayerGlobals".reaverbots_can_use_doors == true:
				use_door = true
	#		target = null
			sight_timer = 5
			print("Lost Sight of : "+body.character+"!")
		
	pass # Replace with function body.

func launcher(delta):
	if in_range == true:
		
		if phase == 0:
			if not current_anim == shoot_animation:
				anim_node.stop(true)
				anim_node.seek(0.00)
				anim_node.play(shoot_animation)
				phase = 1
		
		
		if phase == 1:
			if anim_pos > 0.29:
				var buster_shot_instance = launcher_ammo.instance()
				var buster_rotation = get_rotation_degrees()
				if "ignore_power" in buster_shot_instance:
					buster_shot_instance.ignore_power = true
				
				buster_rotation.y = buster_rotation.y-270
				
				buster_shot_instance.Owner = self
				buster_shot_instance.team = team
				
				if "power" in buster_shot_instance:
					buster_shot_instance.ignore_power = true
					buster_shot_instance.power = power-4
					buster_shot_instance.attack_strength = power
				
				if "energy" in buster_shot_instance:
					buster_shot_instance.energy = energy
					buster_shot_instance.rapid = rapid
					buster_shot_instance.ranged = ranged
					buster_shot_instance.energy_drain = 2
				
				var translation_pos = get_translation()
			
				buster_shot_instance.set_translation(Vector3(translation_pos.x,translation_pos.y-4,translation_pos.z))
				buster_shot_instance.rotation_degrees.y = buster_rotation.y
				
				if "auto_aim" in buster_shot_instance:
					buster_shot_instance.auto_aim = 1
					buster_shot_instance.target = target
					buster_shot_instance.previous_target = target
				
				
				if "has_effects" in buster_shot_instance:
					buster_shot_instance.leak = cause_leak
					buster_shot_instance.fire = cause_fire
					buster_shot_instance.ice = cause_ice
					buster_shot_instance.healing = cause_healing
					buster_shot_instance.electric = cause_electric
				
				$SFX/shoot_sfx.play()
				add_child(buster_shot_instance)
				print(buster_shot_instance.power)
				attacking = false
				react_time = 2
				phase = 0
			pass
		
	pass


func explode():
	phase = 0
	target = null
	locked_on = false
	$aim_ray.set_enabled(false) 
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
#	stab = false
#	ram = false
	jump = 0
	left = 0
	up = 0
	right = 0
	down = 0
	target = null
	explode_now = false
	explode_now2 = false
#	detection_ray.set_enabled(false)

func respawn():
	in_range = false
	target = null
#	set_rotation_degrees(default_rotation)
	set_translation(spawn_point)
	hp = maxhp
	set_visible(true)
	default_ai_mode = spawn_ai_mode
	ai_mode = default_ai_mode
	respawn_timer = default_respawn_timer
	has_spawned = true
	speed = default_speed
	pass



func _on_damage_check_area_entered(area):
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
					$SFX/hit_sfx.play()
					hp-=area_parent.power*2
					
			if "dps" in area:
				if "power" in area:
					previous_damage = area.power
					inside_enemy = 1
					
		pass # Replace with function body.


func _on_damage_check_area_exited(area):
	inside_enemy = 0
	pass # Replace with function body.
