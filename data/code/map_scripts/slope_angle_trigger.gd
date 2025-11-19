extends Area
export var allowed_slope_angle = 45
var entity__default_slope_angle = 30
export var can_grab_ledge = true
export var debug_mode = false
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	if debug_mode == false:
		set_visible(false)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass


func _on_slope_angle_trigger_body_entered(body):
	print("Player entered")
	if body is Player:
		body.allowed_slope_angle = allowed_slope_angle
		if can_grab_ledge == false:
			body.ledge_grab = false
			body.ledge_node.set_enabled(false)
		pass
	pass # Replace with function body.


func _on_slope_angle_trigger_body_exited(body):
	print("Player left")
	if body is Player:
		body.allowed_slope_angle = body.default_allowed_slope_angle
		body.ledge_node.set_enabled(true)
	pass # Replace with function body.
