extends Spatial

# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	$"/root/MultiplayerGlobals".large_distance = true
	$"/root/MultiplayerGlobals".lol = true
	$map_animation.play("Ruin_Path1")
	$"/root/MultiplayerGlobals".location = "Trèana Island"
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
