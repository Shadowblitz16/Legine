extends Spatial
export var waypoint_num = 0
export var next_waypoint = 0
var real_waypoint_number = -1
export var stop_here = false
export var wait_then_continue = false
export var wait_time = 15.00
export var turn_speed = 0.01
export var max_speed = -512
export var accel = 16
export var change_speed = false
export var change_acceleration = false
export var change_turn_speed = false
export var id = 0
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	$"/root/MultiplayerGlobals".waypoint_array0.append(self)
	
	$"/root/MultiplayerGlobals".waypoint_id[id].append(self)
	
	$"/root/MultiplayerGlobals".real_waypoint_number+=1
	real_waypoint_number = $"/root/MultiplayerGlobals".real_waypoint_number
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass


func _on_vehicle_check_body_entered(body):
	print("Boat has arrived at "+str(waypoint_num))
	if "current_waypoint" in body and "stop" in body:
		body.current_waypoint = next_waypoint
		body.stop = stop_here
		
		if change_turn_speed == true:
			body.interpolation_speed = turn_speed
		
		if change_speed == true:
			body.max_speed = max_speed
		
		if change_acceleration == true:
			body.accel = accel
		
		if stop_here == true:
			body.start_timer = wait_time
	pass # Replace with function body.
