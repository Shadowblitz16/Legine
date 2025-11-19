extends Spatial
var snow_processing = null
var rain_porcessing = null
export var snowing = false
export var raining = false
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	snow_processing = $snow.get_process_material()
	print(snow_processing)
	$"/root/MultiplayerGlobals".snow_processing = snow_processing
	if snowing == true:
		$snow.set_emitting(true)
		
	if snowing == false:
		$snow.set_emitting(false)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
