extends Spatial
var parent = null
export var turn_left = false
export var turn_right = false
export var allow_random_turn = false
export var allow_skip = false
export var turn_amount = 90
var target_rotation = 0
var target_waypoint = null
var turn = 0
var debug = false

# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	parent = get_parent()
	if not parent == null:
		parent.car_waypoint_array.append(self)
	if debug == false:
		set_visible(false)
		
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass



func _on_Area_body_entered(body):
	if allow_random_turn == true:
		turn = randi() % 2
		if turn == 0:
			turn_left = true
			turn_right = false
		
		if turn == 1:
			turn_left = false
			turn_right = true
	
	if turn_left == true and allow_skip == false:
#		print("Car is turning...")
		body.target_rotation+=turn_amount
		body.turning_left = true
		body.turning_right = false
			
	if turn_right == true and allow_skip == false:
#		print("Car is turning...")
		body.target_rotation-=turn_amount
		body.turning_right = true
		body.turning_left = false
		
	if turn_left == true and allow_skip == true:
#		print("Car is turning...")
		if randi() % 2 == 1:
			body.target_rotation+=turn_amount
			body.turning_right = false
			body.turning_left = true
#			print("Car has skipped")
			
	if turn_right == true and allow_skip == true:
#		print("Car is turning...")
		if randi() % 2 == 1:
			body.target_rotation-=turn_amount
			body.turning_right = true
			body.turning_left = false
#			print("Car has skipped")
		
		
	pass # Replace with function body.


func _on_Area_body_exited(body):
	randomize()
	pass # Replace with function body.
