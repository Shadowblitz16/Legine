extends Label


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	$"/root/MultiplayerGlobals".pause_time_node = self
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if not $"/root/MultiplayerGlobals".clock == null:
		text = " "+$"/root/MultiplayerGlobals".clock_text
	else:
		text = " "+"7:00"
		
