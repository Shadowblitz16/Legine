extends Control


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	
	set_visible(false)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	#Old code currently crashes the game, though that still achieves
	if Input.is_action_just_pressed("quit_game"):
		$"/root/MultiplayerGlobals".gui_node.set_visible(false)
		set_visible(true)
	
	if Input.is_action_just_pressed("yes") and visible == true:
		get_tree().quit()
		
	if Input.is_action_just_pressed("no") and visible == true:
		$"/root/MultiplayerGlobals".gui_node.set_visible(true)
		set_visible(false)
	pass
