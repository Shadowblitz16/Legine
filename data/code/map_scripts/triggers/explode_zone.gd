extends Area
var parent = null
var Owner = null
var owner_timer = 0.25
var power = 2048
var attack_strength = 2048
var team = 99
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	parent = get_parent()
	power = parent.power*parent.power_upgrade
	print("parent power is "+str(power))
	attack_strength = parent.attack_strength*parent.power_upgrade


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if owner_timer > 0.00:
		owner_timer -=1*delta
	
	if owner_timer < 0.01:
		Owner = parent.Owner
		owner_timer = 0.25
	
#	Owner = parent.Owner
	pass
