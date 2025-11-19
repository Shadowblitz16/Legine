extends Camera

#This script is for the day/night system, it's usually attached to the camera environment object.
var current_parent
var new_parent
var clock
var night_color
var day_color
var dusk_color
var dawn_color
var outside = 1
var red = 0.98
var blue = 0.98
var green = 1
var alpha = 1
var dusk_alpha
var current_color = Color(0.48,0.48,50,1)
var current_dusk_alpha = 1
var color = current_color
var sun_id = null
var lighting = null
var current_energy = 1
var dusk_energy = 0.5
var day_energy = 1
var dawn_energy = 0.5
var night_energy = 0.5
var target_energy = 1



# Called when the node enters the scene tree for the first time.
func _ready():
	lighting = get_node("lighting")
	sun_id = $"/root/MultiplayerGlobals".sun_id
	
	night_color = Color(0.15,0.38,0.50,1)
	
	dusk_color = Color(0.92,0.38,0.08,1)
	
	dawn_color = Color(0.65,0.34,0.54,1)
	
	day_color = Color(0.98,0.98,1,1)
	
#	current_parent = get_parent()
#	new_parent = current_parent.get_parent()
#	print(new_parent)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	color = Color(red,green,blue,alpha)
	dusk_alpha = Color(red,green,blue,current_dusk_alpha)
	$"/root/MultiplayerGlobals".time_of_day_color = color
	$"/root/MultiplayerGlobals".time_of_day_alpha = dusk_alpha
	$"/root/MultiplayerGlobals".lighting_energy = current_energy
	
	if not sun_id == null:
#		print(str(sun_id))
		pass
	
	if $"/root/MultiplayerGlobals".inside_ruin == false:
		lighting.environment.ambient_light_color = color
		if current_energy < target_energy:
			current_energy+=0.1*delta
			pass
			
		if current_energy > target_energy:
			current_energy-=0.1*delta
			pass
	
	if not $"/root/MultiplayerGlobals".clock == null and $"/root/MultiplayerGlobals".day_cycle == true:
		clock = $"/root/MultiplayerGlobals".clock
		
		if clock.PM == 1 and clock.hours > 17 and clock.hours < 19:
			if $"/root/MultiplayerGlobals".time_of_day_texture_weight < 1:
				$"/root/MultiplayerGlobals".time_of_day_texture_weight +=0.1*delta
			
			if not color == dusk_color:
				target_energy = dusk_energy
#				current_color = dusk_color
				
				if red < dusk_color.r:
					red +=0.1*delta
					pass
				
				if blue < dusk_color.b:
					blue +=0.1*delta
					pass
				
				if green < dusk_color.g:
					green +=0.1*delta
				
				if alpha < dusk_color.a:
					alpha+=0.1
				
				if red > dusk_color.r:
					red -=0.05*delta
					pass
				
				if blue > dusk_color.b:
					blue -=0.1*delta
					pass
				
				if green > dusk_color.g:
					green -=0.055*delta
					pass
					
				if alpha > dusk_color.a:
					alpha-=0.1
					
				pass
			
#			print("It's after 5 PM")
			pass
			
		if clock.PM == 1 and clock.hours > 20:
			if current_dusk_alpha > 0:
				current_dusk_alpha -=0.1*delta
			
			if not color == night_color:
				target_energy = night_energy
				
				if red < night_color.r:
					red +=0.1*delta
					pass
				
				if blue < night_color.b:
					blue +=0.1*delta
					pass
				
				if green < night_color.g:
					green +=0.1*delta
				
				if alpha < night_color.a:
					alpha+=0.1
				
				if red > night_color.r:
					red -=0.1*delta
					pass
				
				if blue > night_color.b:
					blue -=0.1*delta
					pass
				
				if green > night_color.g:
					green -=0.1*delta
					pass
					
				if alpha > night_color.a:
					alpha-=0.1
					
				pass
			
#			print("It's after 7 PM")
			
		if clock.AM == 1 and clock.hours > 3 and clock.hours < 6 and not clock.hours == 0:
			if current_dusk_alpha < 1:
				current_dusk_alpha +=0.05*delta
			
			if not color == dawn_color:
				target_energy = dawn_energy
#				current_color = dusk_color
				if red < dawn_color.r:
					red +=0.055*delta
					pass
				
				if blue < dawn_color.b:
					blue +=0.05*delta
					pass
				
				if green < dawn_color.g:
					green +=0.1*delta
				
				if alpha < dawn_color.a:
					alpha+=0.1
				
				
				if red > dawn_color.r:
					red -=0.1*delta
					pass
				
				if blue > dawn_color.b:
					blue -=0.1*delta
					pass
				
				if green > dawn_color.g:
					green -=0.1*delta
					pass
				
				if alpha > dawn_color.a:
					alpha-=0.1
				
				pass
			
#			print("It's after 4 AM")
			
		if clock.AM == 1 and clock.hours > 6 and clock.hours < 12:
			if current_dusk_alpha < 1:
				current_dusk_alpha +=0.05*delta
			
			if $"/root/MultiplayerGlobals".time_of_day_texture_weight > 0:
				$"/root/MultiplayerGlobals".time_of_day_texture_weight -=0.1*delta
			
			if not color == day_color:
				target_energy = day_energy
#				current_color = dusk_color
				if red < day_color.r:
					red +=0.05*delta
					pass
				
				if blue < day_color.b:
					blue +=0.025*delta
					pass
				
				if green < day_color.g:
					green +=0.05*delta
				
				if alpha < day_color.a:
					alpha+=0.05
				
				if red > day_color.r:
					red -=0.05*delta
					pass
				
				if blue > day_color.b:
					blue -=0.025*delta
					pass
				
				if green > day_color.g:
					green -=0.05*delta
					pass
				
				if alpha > day_color.a:
					alpha-=0.05
				
				pass
			
#			print("It's after 7 AM")
			pass
	pass
