extends Label


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	text = "Track : N/A"
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if $"/root/MultiplayerGlobals".show_music == false:
		set_visible(false)
		
	if $"/root/MultiplayerGlobals".show_music == true:
		set_visible(true)
	pass

