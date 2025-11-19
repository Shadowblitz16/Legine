extends Control
export var cycle_enabled = false
var drown_timer = 30
var in_water = 0
var pause = 0
var drown = 0
var seconds = 0.00
var minutes = 0.00
var hours = 8.00
var day = 0
var wait = 0
var AM = 1
var PM = 0
var clock_update = 10  #Time before updating the clock in seconds.
var current_time = "Null"
var spawn_num = 1
var spring_strength = 0
export var time_multiplier = 1.00
var current_area = "Null"
var shield_to_give = "null"
var grab_shield = 0
var lamp_power = false

# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	print("STUPID CLOCK!!!!!!!!!")
#	print(get_parent().name)
	$"/root/MultiplayerGlobals".clock = self
	seconds = 0.00
	minutes = 0.00
	current_time = str(floor(hours))+":"+str(floor(minutes))+"0"
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
#	if Input.is_action_just_pressed("set_night"):
#		PM = 1
#		AM = 0
#		hours = 4
#		minutes = 55
#		pass
#
#	if Input.is_action_just_pressed("set_day"):
#		PM = 0
#		AM = 1
#		hours = 3
#		minutes = 55
#		pass
	
	if $"/root/MultiplayerGlobals".day_cycle == true and cycle_enabled == true and $"/root/MultiplayerGlobals".gamemode == "Free Roam":
		if PM == 1 and hours > 19:
			$"/root/MultiplayerGlobals".lamp_power = true
			
			
			
			if not $"/root/MultiplayerGlobals".current_lighting == null:
				$"/root/MultiplayerGlobals".current_lighting.current_setting.set_fog_enabled(false)
			$"/root/MultiplayerGlobals".sky_rotation_speed = 0.0003375
			pass
			
		if AM == 1 and hours > 6 and hours < 12:
			$"/root/MultiplayerGlobals".lamp_power = false
			
			
			if not $"/root/MultiplayerGlobals".current_lighting == null:
					$"/root/MultiplayerGlobals".current_lighting.current_setting.set_fog_enabled(true)
			$"/root/MultiplayerGlobals".sky_rotation_speed = 0.0027
			pass
			
			
			
		if clock_update > 0:
			clock_update +=1*time_multiplier*delta
		
		if minutes > 60.00:
			minutes = 00.00
			hours+=60*delta
		
		if hours >= 12 and minutes < 60.00 and hours < 24 and PM == 0:
			AM = 0
			PM = 1
		
		if hours == 24 and minutes < 60.00 and AM == 0:
			AM = 1
			PM = 0
		
		if hours > 24.99:
			day+=1
			hours = 1.00
			
		if hours > 23.99:
			PM = 0
			AM = 1
		
		if wait == 0:
			minutes +=1*delta*time_multiplier
		
		if minutes < 9.99 and hours > 12.99:
			if AM == 1 and PM == 0:
				current_time = str(floor(hours-12))+":"+"0"+str(floor(minutes))
			if AM == 0 and PM == 1:
				current_time = str(floor(hours-12))+":"+"0"+str(floor(minutes))
		
		
		if minutes > 9.99 and hours > 12.99:
			if AM == 1 and PM == 0:
				current_time = str(floor(hours-12))+":"+str(floor(minutes))
			if AM == 0 and PM == 1:
				current_time = str(floor(hours-12))+":"+str(floor(minutes))
		
		
		if minutes < 9.99 and hours < 12.99:
			if AM == 1 and PM == 0:
				current_time = str(floor(hours))+":"+"0"+str(floor(minutes))
			if AM == 0 and PM == 1:
				current_time = str(floor(hours))+":"+"0"+str(floor(minutes))
		
		
		if minutes > 9.99 and hours < 12.99:
			if AM == 1 and PM == 0:
				current_time = str(floor(hours))+":"+str(floor(minutes))
			if AM == 0 and PM == 1:
				current_time = str(floor(hours))+":"+str(floor(minutes))
	pass
