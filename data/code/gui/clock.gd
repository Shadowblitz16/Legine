extends Label
var clock = null

# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	clock = $"/root/MultiplayerGlobals".clock
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta):
	clock = $"/root/MultiplayerGlobals".clock
	
	if not clock == null:
		text = clock.current_time
		$"/root/MultiplayerGlobals".clock_text = clock.current_time
		if clock.PM == 1:
			$"PM-AM".text = "PM"
		
		if clock.AM == 1:
			$"PM-AM".text = "AM"

#		if clock.minutes < 10:
#			text = str(clock.hours)+":"+"0"+str(round(+clock.minutes))+" AM"
#
#	if not clock == null:
#		if clock.minutes > 9:
#			text = str(clock.hours)+":"+str(round(+clock.minutes))+" AM"
