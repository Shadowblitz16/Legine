extends Spatial
var map_theme = preload("res://data/Assets/audio/music/map_theme_songs/sky_sands_loop_test.ogg")
var area = "Desert Area"
var location = "Abandoned Island"
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	$map_theme.set_volume_db($"/root/MultiplayerGlobals".music_volume)
	$map_theme.set_stream(map_theme)
	$map_theme.play()
	$"/root/MultiplayerGlobals".track_node.set_stream(map_theme)
	$"/root/MultiplayerGlobals".creepy_music = false
	$"/root/MultiplayerGlobals".random_music = false
	$"/root/MultiplayerGlobals".inside_ruin = false
	$"/root/MultiplayerGlobals".force_jump_springs = false
	$"/root/MultiplayerGlobals".location = location+"\n"+area
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
