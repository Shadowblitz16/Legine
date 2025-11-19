extends KinematicBody
var energy = 1
var power
var ranged = 1
var rapid = 1
var timer = 1
var velocity = Vector3()
var default_speed = 10216
var speed = default_speed*1.25
var auto_aim = 0
var aim_assist = 0.65
var aim_look = 0
var collide_timer = 1
var range_timer = ranged
var material
var target
var target_y
var Owner = null
var team
var single_hit = 1
var attack_strength = power
var wall_hit = 0
var oncoming_damage = 1
var auto_aim_timer = 0.5
var previous_target
var character
var energy_drain = 0.5
var miss_sfx = preload("res://data/Assets/audio/sfx/unsorted/sfx-buster-miss1.wav")
var target_pos = Vector3()
var has_touched_wall = false
var ignore_power = false
var buster_color = Color(1,0.75,0.50,1.00)

var leak = false
var healing = false
var fire = false
var ice = false
var electric = false
var has_effects = true
var blank_buster = preload("res://data/Assets/buster_greyscale.png")
#class_name Buster_Bullet
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	
	print("Has fire is "+str(fire))
#	print(Owner.character)
	material = $buster_container/buster_spr.get_surface_material(0)
	
	
	
#	character = character
#	add_to_group("buster_bullet")
	if not character == "Teisel":
		set_translation(Vector3(0,0.7,0))
	
	set_as_toplevel(true)
#	power = $"/root/MultiplayerGlobals".power
#	energy = $"/root/MultiplayerGlobals".energy
#	rapid = $"/root/MultiplayerGlobals".rapid
#	ranged = $"/root/MultiplayerGlobals".ranged
	range_timer = ranged
	power = get_parent().power
	team = get_parent().team
	Owner = get_parent().Owner
	attack_strength = power
	print(str(Owner))
	print(team)
	$buster_container.team = team
	$buster_container.power = power
	$buster_container.attack_strength = attack_strength
	
	if ignore_power == true:
		var material2
		material2 = material.duplicate()
		material2.set_texture(0,blank_buster)
		$buster_container/buster_spr.set_surface_material(0,material2)
		$buster_container.set_scale(Vector3(power*0.75,power*0.75,power*0.75))
		material2.set_uv1_offset(Vector3(0.05,0,0))
		material2.albedo_color = buster_color
#		$buster_container/buster_shot_mesh.set_surface_material(0,material)
	
	
	
	if ignore_power == false:
		if power >= 1 and power <= 3:
			$buster_container.set_scale(Vector3(power*1.75,power*1.75,power*1.75))
			material.set_uv1_offset(Vector3(0.05,0,0))
			material.albedo_color = Color(0.8, 0.45, 0.58)
	#		$buster_container/buster_shot_mesh.set_surface_material(0,material)
		
		if power > 3 and power <= 5:
			$buster_container.set_scale(Vector3(power*1,power*1,power*1))
			material.set_uv1_offset(Vector3(0.3,0,0))
			material.albedo_color = Color(0.27, 1, 0.52)
	#		$buster_container/buster_shot_mesh.set_surface_material(0,material)
			
			
		if power > 5 and power <= 7:
			$buster_container.set_scale(Vector3(power*0.85,power*0.85,power*0.85))
			material.set_uv1_offset(Vector3(0.05,0,0))
			material.albedo_color = Color(0.8, 0.8, 0.2)
	#		$buster_container/buster_shot_mesh.set_surface_material(0,material)
		
		if power >7 and power <=9:
			material.set_uv1_offset(Vector3(0.8,0,0))
			$buster_container.set_scale(Vector3(power*0.70,power*0.70,power*0.70))
	#		material.albedo_color = Color(0.25, 0.58, 1)
	#		$buster_container/buster_shot_mesh.set_surface_material(0,material)
	
	pass # Replace with function body.
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	print(range_timer)
#	Owner = get_parent().Owner
#	print(str(Owner))
#	print(team)
	
	if range_timer > 0.00:
		range_timer-=energy_drain*delta
		
	if visible == false:
		range_timer = -99
	
	if range_timer < 0.01:
		if has_touched_wall == false:
			remove_me()
	
	if collide_timer > 0.00:
		collide_timer -=4*delta
	
	if timer > 0.00:
		timer-=5*delta
	
	if timer < 0.01:
#		print("Status update")
#		power = $"/root/MultiplayerGlobals".power
#		energy = $"/root/MultiplayerGlobals".energy
#		rapid = $"/root/MultiplayerGlobals".rapid
#		ranged = $"/root/MultiplayerGlobals".ranged
		timer = 1.00
	pass
	
func _physics_process(delta):
	if has_touched_wall == true:
		remove_me()
	
	if visible == false:
		velocity.y = 0
		velocity.z = 0
		velocity.x = 0
		
		
		wall_hit = 1
	
	
	if target == null:
		auto_aim = 0
	
	if auto_aim_timer > 0.00:
		if not target == null and not previous_target == null:
			target_pos = target.get_global_transform().origin
		auto_aim_timer-=1*delta
	
	if auto_aim_timer < 0.01 and auto_aim == 1:
		auto_aim = 2
	
	
	if auto_aim == 1:
		look_at(Vector3(target_pos.x,target_pos.y+aim_assist,target_pos.z),Vector3.UP)
		velocity = -transform.basis.z * delta * speed
	
	
	if auto_aim == 0:
		velocity = -transform.basis.z * delta * speed
	
	
	pass
	velocity = move_and_slide(velocity,Vector3.UP)




func remove_me():
#	print("Removal queued for : "+str(self))
	Owner.energy+=1
	queue_free()
	
	
	pass

#func isqueuedfor_deletion():
#	print(self)
#	pass

func _on_destruction_area_body_entered(body):
	if body is destructible:
		print("I can has explosion?")
		body.hp-=1
		pass # Replace with function body.


func _on_buster_check_body_entered(body):
	print(body)
	if "team" in body:
		if body is Vehicles:
			if "hp" in body:
				print("Body has hp "+str(body.hp))
				body.hp-=power
			speed = 0
			if not get_node_or_null("$SFX/buster_miss_sfx.play") == null:
				$SFX/buster_miss_sfx.play()
			
			has_touched_wall = true
			speed = 0
			velocity.y = 0
			velocity.x = 0
			velocity.z = 0
			
		
		if body is StaticBody and not body.team == team:
			if "hp" in body:
				body.hp-=power
			speed = 0
			$SFX/buster_miss_sfx.play()
			has_touched_wall = true
			speed = 0
			velocity.y = 0
			velocity.x = 0
			velocity.z = 0

	if not "team" in body:
		if body is StaticBody:
			speed = 0
			if not $SFX/buster_miss_sfx == null:
				$SFX/buster_miss_sfx.play()
			has_touched_wall = true
			speed = 0
			velocity.y = 0
			velocity.x = 0
			velocity.z = 0
	
	if not body is Base_Enemy_Mob and not body is Player and not body is Cars and not body is Vehicles:
		if "team" in body:
			print(body.name+" has team")
			if not team == body.team:
				speed = 0
				print(body.name)
				velocity.y = 0
				velocity.x = 0
				velocity.z = 0
				$SFX/buster_hit_sfx.play()
				$buster_container/Particles.set_visible(false)
				if body.has_method("check_damage"):
					body.check_damage(oncoming_damage)
				else:
					var body_parent = body.get_parent()
					if body_parent.has_method("check_damage"):
							print("Parent has check damage!")
							oncoming_damage = power
							body_parent.check_damage(oncoming_damage,0)
		
	
	if body is Player:
		if not body.team == team:
			$SFX/buster_hit_sfx.play()
			print(body.current_character+" "+"Player ID "+str(body))
			print(body.oncoming_damage)
			$buster_container/Particles.set_visible(false)
			speed = 0
			body.knockback_defense-=2*body.knockback_armor
			remove_me()
			
		
	
#	print("contact")
#	if not self == null:
#		if $SFX/buster_miss_sfx.is_playing() == false and $SFX/buster_hit_sfx.is_playing() == false:
#			remove_me()
	pass # Replace with function body.

func check_target(previous_enemy,enemy,character):
	print(character)
	character = character
	previous_target = previous_enemy
	target = enemy
	auto_aim = 1
	print("Buster target is "+str(target))
	pass
