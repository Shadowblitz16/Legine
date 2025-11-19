extends Node2D


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	$"/root/MultiplayerGlobals".mp_msg.set_visible(false)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	$"/root/MultiplayerGlobals".mp_msg.set_visible(false)
	
	
	if Input.is_action_just_pressed("accept"):
		get_tree().change_scene_to(load("res://data/main.tscn"))
		pass
		
	if Input.is_action_just_pressed("reject"):
		get_tree().quit()
		pass
