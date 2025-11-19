extends TextureProgress
var hp = 0
var maxhp = 0
var parent = null
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	parent = get_parent()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	hp = parent.hp
	maxhp = parent.maxhp
	value +=1*delta 
	max_value = 128
	min_value = 0
	#Why do parent and child nodes randomly decide to stop communicating it's freaking annoying
	#forces me to use this dumb hacky solution that wastes cpu cycles.
	pass
