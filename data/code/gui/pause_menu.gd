extends Node2D
var wait = 0
var test = false
var options = false
var equipment = false
var items = false
var map = false

# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	print("Pause menu is processing...")
	

	
	if is_visible() == true:
		wait = 1
	
	if is_visible() == false:
		wait = 0
		set_process(false)
	pass
