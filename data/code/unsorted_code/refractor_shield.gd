extends Spatial
var shield_down = false
var team = 99
var mesh_instance = null
var refractor = null
var net_sync_timer = 0.100
puppetsync var puppet_shield_down setget puppet_shield_down_set
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	mesh_instance = get_node_or_null("0717e0_high")
	refractor = get_node_or_null("refractor_shield/yel_refractor")
	if not refractor == null:
		refractor.parent_mesh = mesh_instance
	
	pass # Replace with function body.




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if not mesh_instance == null:
		if shield_down == true:
			mesh_instance.queue_free()
			mesh_instance = null
			
	net_sync_timer -=1*delta
	if net_sync_timer < 0.01:
		net_sync()
		net_sync_timer = 0.100
	pass

func net_sync():
	rset("puppet_shield_down",shield_down)
	pass


func puppet_shield_down_set(newshield):
	shield_down = newshield
	pass
