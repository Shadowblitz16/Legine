extends ItemList
var game_name_node = null
var game_mode_array = ["Co-op","CTR","Pirates Vs Diggers","Carbons VS System","Doomsday","Free Roam"]
var game_selection_number = 0
var move_sfx = null
var confirm_sfx = null
var menu_selection = 0
var main_scene = null
var game_to_load = null
var options_menu = false
var options_selection = 0
var options_node = null
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	get_tree().connect("network_peer_connected",self,"_player_connected")
	get_tree().connect("network_peer_disconnected",self,"_player_disconnected")
	get_tree().connect("connected_to_server",self,"_connected_to_server")
	
	confirm_sfx = get_node_or_null("../sfx_confirm")
	move_sfx = get_node_or_null("../sfx_move")
	game_name_node = get_node_or_null("../game_label")
	main_scene = get_node_or_null("../../")
	options_node = get_node_or_null("../options_menu")
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	
	
	if visible == true and options_menu == false:
		game_name_node.set_visible(true)
		if game_selection_number < game_mode_array.size() and game_selection_number > -1:
			game_name_node.text = game_mode_array[game_selection_number]
		
		if game_selection_number > game_mode_array.size():
			game_selection_number = game_mode_array.size()
		
		if game_selection_number < 0:
			game_selection_number = 0
		
		
		if Input.is_action_just_pressed("ui_down"):
			menu_selection+=1
			select(menu_selection)
			move_sfx.play()
			
		if Input.is_action_just_pressed("ui_up"):
			menu_selection-=1
			select(menu_selection)
			move_sfx.play()
		
		if menu_selection == 0:
			if Input.is_action_just_pressed("ui_right"):
				move_sfx.play()
				game_selection_number+=1
			
			if Input.is_action_just_pressed("ui_left"):
				move_sfx.play()
				game_selection_number-=1
		
		if menu_selection == 1:
			if Input.is_action_just_pressed("ui_accept"):
				if game_selection_number == 1:
					$"/root/MultiplayerGlobals".is_client = false
					$"/root/MultiplayerGlobals".is_host = true
					$"/root/MultiplayerGlobals".gamemode = "CTR"
					confirm_sfx.play()
					game_to_load = "res://data/gamemodes/CTR/ctr_host_menu.tscn"
					print("Loading "+game_mode_array[game_selection_number]+str("..."))
					get_tree().change_scene(game_to_load)
					
		if menu_selection == 2:
			if Input.is_action_just_pressed("ui_accept"):
				if game_selection_number == 1:
					$"/root/MultiplayerGlobals".is_host = false
					$"/root/MultiplayerGlobals".is_client = true
					$"/root/MultiplayerGlobals".gamemode = "CTR"
					confirm_sfx.play()
					game_to_load = "res://data/gamemodes/CTR/ctr_host_menu.tscn"
					print("Loading "+game_mode_array[game_selection_number]+str("..."))
					get_tree().change_scene(game_to_load)
					
					
		if menu_selection == 1:
			if Input.is_action_just_pressed("ui_accept"):
				if game_selection_number == 0:
					$"/root/MultiplayerGlobals".is_client = false
					$"/root/MultiplayerGlobals".is_host = true
					$"/root/MultiplayerGlobals".gamemode = "Co-op"
					confirm_sfx.play()
					game_to_load = "res://data/gamemodes/mission_mode/MM_host_menu.tscn"
					print("Loading "+game_mode_array[game_selection_number]+str("..."))
					get_tree().change_scene(game_to_load)
					
		if menu_selection == 2:
			if Input.is_action_just_pressed("ui_accept"):
				if game_selection_number == 0:
					$"/root/MultiplayerGlobals".is_host = false
					$"/root/MultiplayerGlobals".is_client = true
					$"/root/MultiplayerGlobals".gamemode = "Co-op"
					confirm_sfx.play()
					game_to_load = "res://data/gamemodes/mission_mode/MM_host_menu.tscn"
					print("Loading "+game_mode_array[game_selection_number]+str("..."))
					get_tree().change_scene(game_to_load)
					
					
					
					
		if menu_selection == 1:
			if Input.is_action_just_pressed("ui_accept"):
				if game_selection_number == 5:
					$"/root/MultiplayerGlobals".is_client = false
					$"/root/MultiplayerGlobals".is_host = true
					$"/root/MultiplayerGlobals".gamemode = "Free Roam"
					confirm_sfx.play()
					game_to_load = "res://data/gamemodes/Free_Roam/free_roam_host_menu.tscn"
					print("Loading "+game_mode_array[game_selection_number]+str("..."))
					get_tree().change_scene(game_to_load)
					
		if menu_selection == 2:
			if Input.is_action_just_pressed("ui_accept"):
				if game_selection_number == 5:
					$"/root/MultiplayerGlobals".is_host = false
					$"/root/MultiplayerGlobals".is_client = true
					$"/root/MultiplayerGlobals".gamemode = "Free Roam"
					confirm_sfx.play()
					game_to_load = "res://data/gamemodes/Free_Roam/free_roam_host_menu.tscn"
					print("Loading "+game_mode_array[game_selection_number]+str("..."))
					get_tree().change_scene(game_to_load)
					
		
		if menu_selection == 3:
			if Input.is_action_just_pressed("ui_accept"):
				print("Options Menu...")
				confirm_sfx.play()
				options_menu = true
				options_node.set_visible(true)
				game_name_node.set_visible(false)
				set_visible(false)
				pass
				
				
		if menu_selection == 4:
			if Input.is_action_just_pressed("ui_accept"):
				print("Exiting game...")
				confirm_sfx.play()
				get_tree().quit()
		
				pass
				
			
	pass

func _player_connected(id) -> void:
	print("Player " +str(id) + "has connected!")
	
	
	
	
func _player_disconnected(id) -> void:
	print("Player " +str(id) + "has disconnected!")
	
	
	
	
	
	
