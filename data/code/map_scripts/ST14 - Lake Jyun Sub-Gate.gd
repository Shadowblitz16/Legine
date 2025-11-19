extends Spatial
var water_fall_door_mat = null
var y_speed = 0.04
var y_amount = 0.00
var old_adjust = 1.9985
var adjust = 0.05
var adjust_range = 0.014
var team = -99

# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	$"/root/MultiplayerGlobals".creepy_music = true
	$"/root/MultiplayerGlobals".random_music = false
	$"/root/MultiplayerGlobals".inside_ruin = true
	$"/root/MultiplayerGlobals".force_jump_springs = true
	water_fall_door_mat = $"ST14R02-anim_doors".get_active_material(0)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
#	if Input.is_action_just_pressed("infinite_weapon_energy"):
#		adjust+=0.002
##		print(adjust)
#
#	if Input.is_action_just_pressed("no_energy"):
#		adjust-=0.002
##		print(adjust)
#
#	if Input.is_action_just_pressed("why"):
#		adjust_range+=0.002
#
#	if Input.is_action_just_pressed("the_abyss"):
#		adjust_range-=0.002
#
#	print("Adjust is "+str(adjust))
#
#	print("Range is "+str(adjust_range))
	
	y_amount-=y_speed*delta
	
	if y_amount < -0.0512+adjust:
		y_amount = -0.0032+adjust+adjust_range
#		water_fall_door_mat.set_uv1_offset(Vector3(0,y_amount,0))
	
	water_fall_door_mat.set_uv1_offset(Vector3(0,y_amount,0))
	pass
