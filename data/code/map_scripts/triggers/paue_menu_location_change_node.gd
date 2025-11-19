extends Spatial
export var area_text = "???????"
export var fallback_location = "???????"
var location = "null"
var parent = null
#This node should be placed as a child of the map's main node


# Called when the node enters the scene tree for the first time.
func _ready():
	parent = get_parent()
	if "location" in parent:
		location = parent.location
	else:
		location = fallback_location
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass


func _on_Area_body_entered(body):
	if body is Player:
		$"/root/MultiplayerGlobals".location = location+" "+area_text
	pass # Replace with function body.
