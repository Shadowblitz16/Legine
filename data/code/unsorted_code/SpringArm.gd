extends SpringArm
export var mouse_sensitivity := 0.05
export var turn_speed := 68
export var mouse := false
var parent = null






# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	rotation_degrees.x = -14.847271
	rotation_degrees.y = 146.350449
	set_as_toplevel(true)
	if mouse == true:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	parent = get_parent()
	pass # Replace with function body.


func _unhandled_input(event: InputEvent) -> void:
#	print(rotation_degrees.x)
#	print(rotation_degrees.y)
	if event is InputEventMouseMotion and mouse == true:
		rotation_degrees.x -= event.relative.y * mouse_sensitivity
		rotation_degrees.x = clamp(rotation_degrees.x,-90.0, 30.0)
		
		rotation_degrees.y -= event.relative.x * mouse_sensitivity
		rotation_degrees.y = wrapf(rotation_degrees.y, 0.0, 360.0)
		
	pass
	
func _process(delta):
	if parent.turn_camera == true:
		if Input.is_action_pressed("turn_right") and parent.pad_number == parent.my_player_number:
			rotation_degrees.y -= turn_speed * delta
			rotation_degrees.y = wrapf(rotation_degrees.y, 0.0, 360.0)
			
		if Input.is_action_pressed("turn_left") and parent.pad_number == parent.my_player_number:
			rotation_degrees.y += turn_speed * delta
			rotation_degrees.y = wrapf(rotation_degrees.y, 0.0, 360.0)
