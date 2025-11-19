extends Spatial


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	$"/root/MultiplayerGlobals".creepy_music = true
	$"/root/MultiplayerGlobals".random_music = false
	$"/root/MultiplayerGlobals".inside_ruin = true
	$"/root/MultiplayerGlobals".force_jump_springs = false
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
