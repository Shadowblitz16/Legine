extends Area

#Used for letting cars damage the player due to odd quirks with old versions of Godot may not be needed
#anymore left in here just in case.
var team = -99
var power = 5
var knockback_strength = 99
var mob_type = "car"
var parent = null
var trigger_fae = true



# Called when the node enters the scene tree for the first time.
func _ready():
	if parent == null:
		parent = get_parent()
	
	if not parent == null:
		if "has_fae" in parent:
			if parent.has_fae == true:
				parent.trigger_fae = true
				trigger_fae = true
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
