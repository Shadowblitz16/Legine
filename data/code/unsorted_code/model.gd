extends Spatial
var model_array = []
var parent = null
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	parent = get_parent()
	model_array.append("res://data/Assets/models/maps/Debug/MML2RollMR/MML2RollMR.tscn")
	model_array.append("res://data/Assets/models/characters/MML2_Models/MML2TronMR.tscn")
	model_array.append("res://data/Assets/models/characters/MML2_Models/MML2MegamanMR.tscn")
	model_array.append("res://data/Assets/models/characters/MML2_Models/MML2TeiselMR.tscn")
	model_array.append("res://data/Assets/models/characters/MML2_Models/MML2BadMegaman.tscn")
	model_array.append("res://data/Assets/models/characters/MML2_Models/Yuna_MP.tscn")
	model_array.append("res://data/Assets/models/characters/MML1_Models/combined_model/AllCharacters.tscn")
	
	if $"/root/MultiplayerGlobals".offline_mode == true:
		update_character("null")
	
	
	
	
	pass # Replace with function body.
	
	$"/root/MultiplayerGlobals".player_model_array = model_array

func update_character(current_character):
	if parent.current_character == "MML2RollMR":
		var character_model_node = load(model_array[0])
		var character_model_instance = character_model_node.instance()
		var character = add_child(character_model_instance)
		
	if parent.current_character == "MML2TronMR":
		var character_model_node = load(model_array[1])
		var character_model_instance = character_model_node.instance()
		var character = add_child(character_model_instance)
		
	if parent.current_character == "MML2MegamanMR":
		var character_model_node = load(model_array[2])
		var character_model_instance = character_model_node.instance()
		var character = add_child(character_model_instance)
	pass # Replace with function body.
		
	if parent.current_character == "MML2TeiselMR":
		var character_model_node = load(model_array[3])
		var character_model_instance = character_model_node.instance()
		var character = add_child(character_model_instance)
		
	if parent.current_character == "MML2BadMegaman":
		var character_model_node = load(model_array[4])
		var character_model_instance = character_model_node.instance()
		var character = add_child(character_model_instance)
		
	
	if parent.current_character == "Yuna_MP":
		var character_model_node = load(model_array[5])
		var character_model_instance = character_model_node.instance()
		var character = add_child(character_model_instance)
		
		
	if parent.current_character == "MML1_Characters":
		var character_model_node = load(model_array[6])
		var character_model_instance = character_model_node.instance()
		var character = add_child(character_model_instance)
	
	print("Loading model for "+str(parent.current_character))
	pass

