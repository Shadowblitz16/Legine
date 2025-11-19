extends Spatial
var team := 1
var capture_progress := 0.00
var capturing := false
export var capture_speed = 16
var player = null
var finished := false
var capture_scale = Vector3(1,1,1)
var allied_unit = false
var array_check = 2
var enemy_present = false
var ally_count = 0
var enemy_count = 0


var team_array = []
var team0 := 0
var team1 := 1
var team2 := 2
var team3 := 3
var team4 := 4
var team5 := 5

# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	if $"/root/MultiplayerGlobals".liberation == false:
		queue_free()
	
	team_array.append(team0)
	team_array.append(team1)
	team_array.append(team2)
	team_array.append(team3)
	team_array.append(team4)
	team_array.append(team5)
	print(team_array)
	$"/root/MultiplayerGlobals".capture_node_count+=1
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if capture_progress < 0.00:
		capture_progress = 0.00
	
	if ally_count == 0 and enemy_count == 0 and finished == false:
		capture_progress-=capture_speed*delta
	
	
	
	
	if array_check < 0.01:
#		print("Allied Units : "+str(ally_count))
#		print("Enemy Units : "+str(enemy_count))
		if finished == false:
			print(self.name+": "+str(capture_progress)+"%")
		
		if enemy_count > 0 or ally_count > 0:
			if finished == false:
				capturing = true
		
		array_check = 1
		
	if array_check > 0.00:
		array_check -=1*delta
	
#	print(scale)
	if capturing == false and finished == false:
		capture_progress-=capture_speed*delta

	if capturing == true and finished == false:
		if ally_count > 0:
			capture_progress-=capture_speed*ally_count*delta
		
		if enemy_count > 0:
			capture_progress+=capture_speed*enemy_count*delta
			
			
			
		
#		print(capture_progress)
		
		
		if capture_progress > 99.00:
			capture_progress = 100
			if $"/root/MultiplayerGlobals".capture_node_count > 0:
				$"/root/MultiplayerGlobals".liberation_progress+=100/$"/root/MultiplayerGlobals".capture_node_count+1
			$"/root/Globals/get_zenny_sfx".play()
#			var material = $capture_size.get_surface_material(0)
#			material.set_albedo(Color(0.1, 0.25, 0.7, 0.35))
			finished = true
			capturing = false
		
				
		
			pass
	pass


func _on_Area_body_entered(body):
	if not body is Player:
		if "team" in body:
			if body.team == team:
				ally_count+=1
				capture_progress-=1
				capturing = true
				pass
				
	if not body is Player:
		if "team" in body:
			if not body.team == team:
				enemy_count+=1
				capture_progress+=1
				capturing = true
				pass
			
		pass
	
	if body is Player:
		print("Capture Activated")
		if body.team == team:
			ally_count+=1
			capture_progress-=1
			capturing = true
			player = body
			print("Ally Entered Node.")
		
		
		if not body.team == team:
			enemy_count+=1
			capture_progress+=1
			capturing = true
			player = body
			print("Capturing = "+str(capturing))
	pass # Replace with function body.


func _on_Area_body_exited(body):
	prints(team, body.team)
	if not body is Player:
		if "team" in body:
			if not body.team == team:
				enemy_count-=1
				
			if body.team == team:
				ally_count-=1
	
	if body is Player:
		if "team" in body:
			if not body.team == team:
				enemy_count-=1
				
			if body.team == team:
				ally_count-=1
	
	print("Capture Deactivated.")
	pass # Replace with function body.


func set_capture_scale(cap_scale,location):
	set_scale(cap_scale)
	set_global_transform(location)
