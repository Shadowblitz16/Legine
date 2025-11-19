extends Label
var draw_time = 5

# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	draw_time-=1*delta
	
	if draw_time < 0.01:
		set_visible(false)
		draw_time = 5
	pass
