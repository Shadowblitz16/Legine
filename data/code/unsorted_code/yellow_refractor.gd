extends Spatial
var player_nearby = false
export var grabbed = false
var current_body = null
var refractor_owner = null
var timer = 2
var refractor_respawn = false
var height = -0.01
var height_speed = 0.25
var switch_direction = false
var refractor_num = -1
var refractor_array = [] 
var parent = null
var parent_mesh = null
var near_console = false
var net_sync_timer = 0.150
export var is_flag = false
export var required_keys = 3
export var shield_down = true
# Declare member variables here. Examples:
# var a = 2
# var b = "text"
mastersync var puppet_shield_down2 setget puppet_shield_down_set2
remotesync var puppet_shield_down setget puppet_shield_down_set

# Called when the node enters the scene tree for the first time.
func _ready():
	set_network_master(1)
	$"/root/MultiplayerGlobals".refractor_array.append(self)
	refractor_num = $"/root/MultiplayerGlobals".refractor_array.size()
	parent = get_parent()
	print(str($"/root/MultiplayerGlobals".refractor_array))
	print(refractor_num)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
#	print(shield_down)
	
	if net_sync_timer > 0.00:
		net_sync_timer -=1*delta
	
	if net_sync_timer < 0.01:
		net_sync()
	
	if timer > 0.00:
		timer-=1*delta
	
	if timer < 0.01:
		if not refractor_owner == null:
			if refractor_owner.has_refractor == false and refractor_respawn == false:
				print(str(refractor_owner)+": "+refractor_owner.nickname+" no longer has the refractor!")
				refractor_respawn = true
				timer = 10
				pass
		
		if refractor_respawn == false:
			timer = 2
		
		if refractor_respawn == true:
			refractor_owner = null
			refractor_respawn = false
			set_visible(true)
			timer = 2
	if is_flag == true:
		$flag_node.set_visible(true)
		$"16f20".set_visible(false)
		pass


	if is_flag == false:
		$"16f20".set_visible(true)
		$flag_node.set_visible(false)
		$"16f20".rotate_y(2*delta)
		if switch_direction == true:
			translate(Vector3(0,height_speed*delta,0))
			height-=height_speed*delta
			
		if switch_direction == false:
			translate(Vector3(0,-height_speed*delta,0))
			height+=height_speed*delta
			
		if height > 0.50:
			switch_direction = true
		
		if height < 0.01:
			switch_direction = false
	
	
	if not current_body == null:
		if current_body.grab_refractor == true:
			pass
		
	if not current_body == null and player_nearby == true and visible == true and shield_down == true:
		if Input.is_action_just_pressed("use_door"+current_body.p_text) or current_body.use_door == true:
			if not current_body == null:
				current_body.has_refractor = true
				current_body.held_refractors+=1
				print(str(current_body)+":"+current_body.nickname+" Has grabbed the refractor!")
				$refractor_get_sfx.play()
				set_visible(false)
				
	if not parent == null:
		if "shield_down" in parent:
			if shield_down == true:
				parent.shield_down = true




func _on_grab_refractor_area_body_entered(body):
	if body is Player:
		current_body = body
		print("Hi "+str(body)+" "+body.character+"!")
		player_nearby = true


func _on_grab_refractor_area_body_exited(body):
	if body is Player:
		player_nearby = false
		if body.has_refractor == true:
			print("Refractor is in "+str(body)+":"+body.nickname+"'s inventory")
		refractor_owner = current_body
		current_body = null
	pass # Replace with function body.


func _on_console_area_body_entered(body):
	if body is Player:
		if not body.team == 4:
			near_console = true
			body.near_console = true
			body.console = get_node_or_null(".")
	pass # Replace with function body.


func _on_console_area_body_exited(body):
	if body is Player:
		body.near_console = false
	pass # Replace with function body.






func net_sync():
	rset("puppet_shield_down",shield_down)
	rset("puppet_shield_down2",shield_down)
	net_sync_timer = 0.150
	pass


func puppet_shield_down_set(newshield):
	if not parent == null:
		if "shield_down" in parent:
			shield_down = newshield
			parent.shield_down = newshield
	pass



func puppet_shield_down_set2(newshield):
	if not parent == null:
		if "shield_down" in parent: 
			shield_down = newshield
			parent.shield_down = newshield
	pass


