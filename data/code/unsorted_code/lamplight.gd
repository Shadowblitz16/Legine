extends Spatial
export var The_Old_City = false
export var custom_color = false
export var red = 0.8
export var blue = 0.02
export var green = 0.44
export var alpha = 0.5
export var light_range = 1
class_name old_light
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	if $"/root/MultiplayerGlobals".enable_lights == false:
		queue_free()
		pass
	
	if custom_color == true:
		$OmniLight.omni_range = light_range
		$OmniLight.light_color = Color(red,green,blue,alpha)
	
	if The_Old_City == true:
		$OmniLight.light_color = Color(0.5,0.4,0.2,0.5)
	pass # Replace with function body.


#Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if $"/root/MultiplayerGlobals".lamp_power == true:
		$OmniLight.set_visible(true)
		pass

	if $"/root/MultiplayerGlobals".lamp_power == false:
		$OmniLight.set_visible(false)
		pass
func lamp_on():
	set_visible(true)
	
func lamp_off():
	set_visible(false)
