extends Area
var team

# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	if is_visible() == false:
		set_collision_layer_bit(9,false)
	
	team = get_parent().team
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if is_visible() == true:
		set_collision_layer_bit(9,true)
		
	if is_visible() == false:
		set_collision_layer_bit(9,false)
	pass
