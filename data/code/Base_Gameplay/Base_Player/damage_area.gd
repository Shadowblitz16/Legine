extends Area
var team = 99
var attack_strength = 7
var knockback_strength = 1
var power = 5
var parent = null
var dps = true
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	parent = get_parent()
	if "team" in parent:
		team = parent.team
	
	if "power" in parent:
		power = parent.attack_strength
	
	if "attack_strength" in parent:
		attack_strength = parent.attack_strength
		print("Explosion strength is "+str(parent.attack_strength))
		print(attack_strength)
	
	
	set_collision_mask_bit(30,true)
#	set_process(false)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.


