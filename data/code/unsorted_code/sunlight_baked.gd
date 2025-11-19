extends DirectionalLight


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	$"/root/MultiplayerGlobals".sun_id = get_node(".")
	print("Sun Node is "+str($"/root/MultiplayerGlobals".sun_id))
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	light_color = $"/root/MultiplayerGlobals".time_of_day_color
	$shade_baked.light_color = $"/root/MultiplayerGlobals".time_of_day_color
#	if visible == true:
#		if $"/root/MultiplayerGlobals".day_cycle == true:
#			set_visible(false)
#	pass
