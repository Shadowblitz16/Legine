extends Area
class_name Buster_Check
var team
var parent
var single_hit = 1
var attack_strength = 1
var power = 1
var Owner
var leak = false
var healing = false
var fire = false
var ice = false
var electric = false
var has_effects = true
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	set_collision_mask_bit(0,true)
	parent = get_parent().get_parent()
	Owner = parent.get_parent().Owner
#	print(parent)
	team = parent.team
	fire = parent.fire
	ice = parent.ice
	electric = parent.electric
	healing = parent.healing
	leak = parent.leak
	attack_strength = parent.attack_strength
	power = attack_strength
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
