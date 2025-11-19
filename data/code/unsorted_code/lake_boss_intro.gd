extends KinematicBody
var boss = preload("res://data/Assets/MML1/bosses/lake_boss.tscn")
var destroyed = load("res://data/code/Base_Gameplay/Base_Entities/small_explosion.tscn")
var boss_instance
export var team = 4
export var attack_strength = 64
var crush = 1024
export var max_speed = 64
var default_max_speed = max_speed
export var max_hp = 48

export var default_gravity = 20
var current_gravity = default_gravity
var gravity = Vector3.DOWN * current_gravity
export var explode_size = 5
export var explosion_speed = 10
export var explosion_adjust = Vector3(0,1,0)

var speed = max_speed

var hp = max_hp

var target = null
var target_location = Vector3()

var ai_mode = -1
#-1 is idle
#0 is roam
#1 is attack

var state = "null"
var LEFT = false
var RIGHT = false
var UP = false
var DOWN = false
var turn_left = false
var turn_right = false
var jump = false
var velocity = Vector3()
var self_position = Vector3()
var turn_speed = 0.01


#Animations
var reav_stand = "anim_000"
var reav_walk = "anim_000"
var reav_hit = ""
var reav_shoot = ""
var reav_attack = ""
var anim_player
var anim_position
var intro = 0
var intro_timer = 1
var spawn_location = Vector3()
var spawn_rotation = Vector3()

# Called when the node enters the scene tree for the first time.
func _ready():
	randomize()
	translate(Vector3(0,randi() % 20,0))
	UP = true
	anim_player = get_node("lake_boss_intro_fixed/AnimationPlayer")
	anim_player.play(reav_stand)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	
	
	if $destroy_houses.is_colliding() == true:
		var object = $destroy_houses.get_collider()
		var thing = object.get_parent()
		if thing.has_method("check_damage"):
			thing.check_damage(crush,null)
#			print("")
	
	
	spawn_location = self.get_translation()
	spawn_rotation = self.get_rotation_degrees()
	
	if intro == 3:
		print("Scene finished start the spawner.")
	
	if intro_timer > 0.00:
		intro_timer-=1*delta
	
	if intro_timer < 0.01:
		if intro == 1:
			intro_timer = 1
			$"lake_boss_intro_fixed/1540_high".translate(Vector3(0,1,0))
			intro = 2
	
	
	if intro < 2:
		anim_player.seek(0.0000)
		if is_on_floor():
			if intro == 0:
				explode()
				$SFX/landing_impact_sfx.play()
				intro_timer = 1
				intro = 1
			pass
	
	velocity += gravity * delta
	velocity.x = 0
	velocity.z = 0
	
	var vy = velocity.y
	self_position = self.get_translation()
	
	if not target == null:
		target_location = target.get_translation()
	
	if not target == null:
		move_towards_target()
	
#
#	if velocity.x > max_speed:
#		velocity.x = max_speed
#
#	if velocity.z > max_speed:
#		velocity.z = max_speed
#
#	if velocity.x < -max_speed:
#		velocity.x = -max_speed
#
#	if velocity.z < -max_speed:
#		velocity.z = -max_speed
	
#	print(UP)
	anim_position = anim_player.current_animation_position
	
	if ai_mode == 0:
		if UP == true:
			if not anim_player.current_animation == reav_walk:
				anim_player.play(reav_walk)
			velocity = -transform.basis.z * speed
			
		if randi() % 2 == 1:
			turn_right = true
			turn_left = false
			
		if randi() % 2 == 1:
			turn_left = true
			turn_right = false
		
		
		if turn_left == true:
			rotate_y(-turn_speed)
			
		if turn_right == true:
			rotate_y(turn_speed)
	
	velocity.y = vy
	
	velocity = move_and_slide_with_snap(velocity,Vector3.DOWN,Vector3.UP)
	
	pass


func move_towards_target():

#	var target_rotation = target.get_rotation_degrees()
	
	look_at(target_location, Vector3(0,1,0))
	rotation.x = 0
	rotation.z = 0
	
#	set_rotation_degrees(Vector3(self_rotation.x,0,self_rotation.z))
	pass

func roam():
	
	pass

func attack():
	
	pass








func explode():
	var b = destroyed.instance()
	b.start(self.get_global_transform())
	b.attack_strength = attack_strength
	b.team = team
	b.damage_area = false
	b.def_xscale = explode_size
	b.def_yscale = explode_size
	b.def_zscale = explode_size
	b.x_speed = explosion_speed
	b.y_speed = explosion_speed
	b.z_speed = explosion_speed
	b.boss_explode = true
	b.translate(explosion_adjust)
	get_tree().get_root().add_child(b)






