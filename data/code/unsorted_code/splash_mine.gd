extends RigidBody
export var timer = 2
var parent = null
var team = 99
export var explode_size = 5
export var explosion_speed = 12
export var explosion_adjust = Vector3(0,0.1,0)
var forward = Vector3.FORWARD
var direction
var launch_power = 2
var destroyed = preload("res://data/code/Base_Gameplay/Base_Entities/small_explosion.tscn")
var speed = 4
var safe_timer = 1
var attack_strength = 1024
var power = 1024

var power_upgrade = 1.00
var energy_upgrade = 1.00
var range_upgrade = 1.00
var rapid_upgrade = 1.00
var special_upgrade = 1.00

var Owner = null
var previous_player = null
var check_owner_timer = 1
var safe_to_explode = true
var previous_delta = 0
var fps = 60
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	print(parent)
	if not parent == null:
		if parent.mob_type == "player":
			parent.special_weapon_energy-=1
			forward = parent.transform.basis.z.normalized()
	Owner = parent
	set_as_toplevel(true)
	
	
	apply_central_impulse(-transform.basis.z * speed)
#	explode()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if safe_timer > 0.00:
		safe_timer-=1.0*delta
	
	if check_owner_timer > 0.00:
		check_owner_timer-=1.05*delta
	
	if check_owner_timer < 0.01:
		if not Owner == null:
#			print(str($explode_zone.Owner))
			$explode_zone.Owner = Owner
			if "KO" in Owner:
				if not Owner.KO == 0:
					explode()
		check_owner_timer = 1
	pass





func explode():
	var b = destroyed.instance()
#	b.dps = true
	b.start(self.get_global_transform())
	b.team = 99
	b.damage_area = false
	b.def_xscale = explode_size
	b.def_yscale = explode_size
	b.def_zscale = explode_size
	b.x_speed = explosion_speed
	b.y_speed = explosion_speed
	b.z_speed = explosion_speed
	b.translate(explosion_adjust)
	b.timer = timer
	b.parent = self
	b.attack_strength = attack_strength+power
	get_tree().get_root().add_child(b)
	if not previous_player == null:
		previous_player.attacker = Owner
	queue_free()


func _on_explode_zone_body_entered(body):
	if body is Player or body is Base_Enemy_Mob:
		if safe_timer < 0.01:
			if "hp" in body:
				if not "armor" in body:
					body.hp-=power
				
				if "armor" in body:
					body.hp-=power*body.armor
			
			print("Attacker is you "+str($explode_zone.Owner)+"!")
			body.attacker = $explode_zone.Owner
			previous_player = body
			
			if $"/root/MultiplayerGlobals".safe_to_explode == true:
				explode()
	pass # Replace with function body.


func _on_explode_zone_area_entered(area):
	explode()
