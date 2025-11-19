extends WorldEnvironment
var current_setting
var large_distance = false

# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	current_setting = get_environment()
	$"/root/MultiplayerGlobals".current_lighting = self
	large_distance = $"/root/MultiplayerGlobals".large_distance
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	if $"/root/MultiplayerGlobals".inside_ruin == false:
		if large_distance == false:
			current_setting.set_fog_depth_begin(32)
			current_setting.set_fog_depth_end(128)
		
		if large_distance == true:
			current_setting.set_fog_depth_begin(256)
			current_setting.set_fog_depth_end(512)
	
	if $"/root/MultiplayerGlobals".day_cycle == true and not current_setting == null and $"/root/MultiplayerGlobals".inside_ruin == false:
		current_setting.set_ambient_light_energy($"/root/MultiplayerGlobals".lighting_energy)
		if current_setting.is_fog_enabled() == true:
			current_setting.set_fog_color($"/root/MultiplayerGlobals".time_of_day_color)
			current_setting.set_fog_sun_color($"/root/MultiplayerGlobals".time_of_day_color)
			pass 
	pass
