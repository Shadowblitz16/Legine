extends Spatial
export var team = 0
export var special_weapon_number = 1 #0 is Kick, #1 is Splash Mine, #2 is Shield Arm
var near_player = false
var p_text = "null"

# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	if special_weapon_number == 1:
		$weapon_icons_spr.play("splash_mine")
	
	if special_weapon_number == 2:
		$weapon_icons_spr.play("shield_arm")
		
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass


func _on_change_wpn_zone_body_entered(body):
	print("A player is near a weapon station...")
	if body is Player:
		p_text = body.p_text
		near_player = true
		if body.team == team:
			body.can_swap = true
			body.swap_weapon = special_weapon_number
			print("That player is on the same team!")
	pass # Replace with function body.


func _on_change_wpn_zone_body_exited(body):
	print("A player has left the weapon station...")
	if body is Player:
		near_player = false
		p_text = "null"
		body.can_swap = false
	pass # Replace with function body.
