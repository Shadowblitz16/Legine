extends KinematicBody
var velocity = Vector3()
var default_gravity = 20
var current_gravity = default_gravity
var gravity = Vector3.DOWN * current_gravity
var launch_speed = 7
var destroyed = preload("res://data/Assets/models/entities/explosions/small_explosion.tscn")
export var explode_size = 5
export var explosion_speed = 10
var speed = 64
var oncoming_damage = 64
var team = 99
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	velocity.y = launch_speed
	pass # Replace with function body.

func start(xform):
	set_global_transform(xform)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	velocity += gravity * delta
	velocity = move_and_slide_with_snap(velocity,Vector3.DOWN,Vector3.UP)
	velocity = -transform.basis.z * speed
	
	if $wall_check.is_colliding():
		var thing = $wall_check.get_collider()
		var object = thing.get_parent()
#		print(object)
		
		if object.has_method("check_damage"):
			oncoming_damage = 32
			object.check_damage(oncoming_damage,null)
	
	
	if is_on_wall():
		explode()
	pass


func explode():
	if $"/root/MultiplayerGlobals".boss2_inst == self:
		$"/root/MultiplayerGlobals".boss2_inst = null
		
	if $"/root/MultiplayerGlobals".boss3_inst == self:
		$"/root/MultiplayerGlobals".boss3_inst = null
		
	if $"/root/MultiplayerGlobals".boss4_inst == self:
		$"/root/MultiplayerGlobals".boss4_inst = null
		
	if $"/root/MultiplayerGlobals".boss1_inst == self:
		$"/root/MultiplayerGlobals".boss1_inst = null
	
	if $"/root/MultiplayerGlobals".debug_mode == 1:
		print("Object Location = ",global_transform)
	var b = destroyed.instance()
	b.start(self.get_global_transform())
	b.def_xscale = explode_size
	b.def_yscale = explode_size
	b.def_zscale = explode_size
	b.x_speed = explosion_speed
	b.y_speed = explosion_speed
	b.z_speed = explosion_speed
	var attack_node = b.get_node("damage_area")
	attack_node.attack_strength = 10
	get_tree().get_root().add_child(b)
	queue_free()
	pass


func _on_explode_zone_body_entered(body):
	if body is Player:
		explode()
		
#	if body is mob_target and not team == team:
#		explode()
	pass # Replace with function body.
