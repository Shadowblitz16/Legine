extends MeshInstance
export var y_speed = 0.01
var y_amount = 0
var max_y = 0.15
var min_y = 0.05
var switch = false
var rando_adjust = 0.2

# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	$AnimationPlayer.play("hover")
	pass # Replace with function body.
	
func _process(delta):
	$boat1.set_scale(Vector3(0.75,0.75,0.75))
