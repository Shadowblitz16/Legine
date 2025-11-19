extends Spatial
export var team = 0
export var game_mode = "CTR"
var material = null
var chest_instance = null
var texture_list = []
var has_refractor = false
var inside_chest = false
var default_texture = preload("res://data/Assets/ktx_chest.png")
var pirate_texture = preload("res://data/Assets/pirate_chest.png")
var digger_texture = preload("res://data/Assets/digger_chest.png")
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	
	
	
	
	var chest_instance = get_node("3520_high/Skeleton/Mesh_0")
	material = chest_instance.get_active_material(0)
	
	
	if team == 0:
		material.set_texture(0,digger_texture)
		pass
		
	
	if team == 1:
		material.set_texture(0,pirate_texture)
		pass
	
	if team == 99:
		material.set_texture(0,default_texture)
		pass
	
	chest_instance.set_surface_material(0,material)
	
	if not game_mode == $"/root/MultiplayerGlobals".gamemode:
		queue_free()
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass


