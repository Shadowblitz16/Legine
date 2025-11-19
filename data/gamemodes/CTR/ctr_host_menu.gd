extends Spatial
var selection = 0
var max_size = 0
var current_map = null
var show_map = 0
var map_number = 0
var control_info = "\n \n Change settings with the left and right dpad or arrow keys."
var map_info = "Map Info :\n"+"Kito Falls a very early unoptimized test map, but it supports \n CTR and Pirates VS Diggers."
var title_screen = "res://data/gamemodes/CTR/main.tscn"
var game_to_load = "Null"
var update_timer = 0.2
var char_selection = 0
var main_menu_active = true
var game_active = false
#Lobby checks ready is ignored for now, only hosts can start the game
var start_game = false
var ready = false
var game_scene = null
var game_scene_instance = null
var port = 0
var ip = "0.0.0.0"
var max_players = 4
var server = null
var client = null
var check_players_timer = 1.00
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	$"/root/MultiplayerGlobals".keys_have = 0
	$"/root/MultiplayerGlobals".large_distance = false
	$"/root/MultiplayerGlobals".end_game = false
	$"/root/MultiplayerGlobals".time_limit_seconds = $"/root/MultiplayerGlobals".default_time_limit_seconds
	$"/root/MultiplayerGlobals".time_limit_minutes = $"/root/MultiplayerGlobals".default_time_limit_minutes
	if $"/root/MultiplayerGlobals".is_host == true and $"/root/MultiplayerGlobals".is_client == false:
		$"/root/Network".create_server()
		
	if $"/root/MultiplayerGlobals".is_client == true and $"/root/MultiplayerGlobals".is_host == false:
		$"/root/Network".join_server()
	
	
#	port = $"/root/MultiplayerGlobals".port
#	ip = $"/root/MultiplayerGlobals".target_ip
#	max_players = $"/root/MultiplayerGlobals".max_players
#
#	if $"/root/MultiplayerGlobals".is_host == true and $"/root/MultiplayerGlobals".is_client == false:
#		var peer = NetworkedMultiplayerENet.new()
#		peer.create_server(port, max_players)
#		get_tree().network_peer = peer
#		server = get_tree().get_network_peer()
#		set_network_master(1,false)
#
#		print("Server ID is "+str(server))
#
#		if get_tree().is_network_server() == true:
#			$"/root/MultiplayerGlobals".is_host = true
#			$"/root/MultiplayerGlobals".is_client = false
		
		
#	if $"/root/MultiplayerGlobals".is_client == true and $"/root/MultiplayerGlobals".is_host == false:
#		var peer = NetworkedMultiplayerENet.new()
#		peer.create_client(ip,port)
#		get_tree().network_peer = peer
#		client = get_tree().get_network_peer()
#
#		print("Client ID is "+str(client))
#
#		if get_tree().is_network_server() == true:
#			$"/root/MultiplayerGlobals".is_host = false
#			$"/root/MultiplayerGlobals".is_client = true
	
	
	
	$"/root/MultiplayerGlobals".game_instance = self
	$main_menu/P1_Char.text = $"/root/MultiplayerGlobals".char_name_list[$"/root/MultiplayerGlobals".player0_character]
	$main_menu/P1_Char2.text = $"/root/MultiplayerGlobals".char_name_list[$"/root/MultiplayerGlobals".player1_character]
	$main_menu/P1_Char3.text = $"/root/MultiplayerGlobals".char_name_list[$"/root/MultiplayerGlobals".player2_character]
	$main_menu/P1_Char4.text = $"/root/MultiplayerGlobals".char_name_list[$"/root/MultiplayerGlobals".player3_character]
	
	$ctr_options_menu.parent = self
	$ctr_options_menu.move_sfx = get_node("menu_move_sfx")
	$ctr_options_menu.accept_sfx = get_node("menu_accept_sfx")
	$"/root/MultiplayerGlobals".gamemode = "CTR"
	max_size = $main_menu/CTR_Menu.get_item_count()
	$main_menu/CTR_Menu.add_item(" Map",null,true)
	$main_menu/CTR_Menu.add_item(" P1 Character",null,true)
	$main_menu/CTR_Menu.add_item(" P2 Character",null,true)
	$main_menu/CTR_Menu.add_item(" P3 Character",null,true)
	$main_menu/CTR_Menu.add_item(" P4 Character",null,true)
	$main_menu/CTR_Menu.add_item(" P1 Team",null,true)
	$main_menu/CTR_Menu.add_item(" P2 Team",null,true)
	$main_menu/CTR_Menu.add_item(" P3 Team",null,true)
	$main_menu/CTR_Menu.add_item(" P4 Team",null,true)
	
	$main_menu/CTR_Menu.add_item(" CTR Options",null,true)
	$main_menu/CTR_Menu.add_item(" Start Game",null,true)
	$main_menu/CTR_Menu.add_item(" Exit",null,true)
	
	$main_menu/CTR_Menu.select(0)
	max_size = $main_menu/CTR_Menu.get_item_count()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):

#	if check_players_timer > 0.00:
#		check_players_timer-=1*delta
#
#	if check_players_timer < 0.01:
#		$"/root/MultiplayerGlobals".client_nodes = get_tree().get_network_connected_peers()
#		print($"/root/MultiplayerGlobals".client_nodes)
#		check_players_timer = 1.00
		
	
	
	$main_menu/map_info.text = str($"/root/MultiplayerGlobals".map_to_load)
	if start_game == true:
		pass
	
	if game_active == false:
		if $ctr_options_menu.is_visible() == false and $main_menu.is_visible() == false:
			$main_menu.set_visible(true)
			selection = 0
			$main_menu/CTR_Menu.select(0)
		
		if update_timer > 0.00:
			update_timer-=1*delta
			
		if update_timer < 0.01:
			$main_menu/P1_TM.text = "Team "+str($"/root/MultiplayerGlobals".p1_team)
			$main_menu/P2_TM.text = "Team "+str($"/root/MultiplayerGlobals".p2_team)
			$main_menu/P3_TM.text = "Team "+str($"/root/MultiplayerGlobals".p3_team)
			$main_menu/P4_TM.text = "Team "+str($"/root/MultiplayerGlobals".p4_team)
			update_timer = 0.2
		
		if $main_menu.is_visible() == true:
			if Input.is_action_just_pressed("ui_left") or Input.is_action_just_pressed("ui_right"):
				$menu_move_sfx.play()
				
			if Input.is_action_just_pressed("ui_up") or Input.is_action_just_pressed("ui_down"):
				$menu_move_sfx.play()
			
			if selection < 1:
				selection = 0
			
			if selection > max_size-1:
				selection = max_size
			
			if Input.is_action_just_pressed("ui_up"):
				selection-=1
				
			if Input.is_action_just_pressed("ui_down") and selection < max_size-1:
				selection+=1
			
			
			$main_menu/CTR_Menu.select(selection)
			
			if selection == 0:
				if $"/root/MultiplayerGlobals".offline_mode == true or get_tree().is_network_server() == true:
					$main_menu/map_info.text = $"/root/MultiplayerGlobals".map_list[$"/root/MultiplayerGlobals".map_number]
				
				if map_number == 0:
					$main_menu/info.text = map_info+control_info
				
			
			if selection > 0 and selection < 5:
				$main_menu/info.text = "Select your character."
				
			if selection > 4 and selection < 9:
				$main_menu/info.text = "Change your team.\n 0 Diggers \n 1 Pirates \n 4 System "
				
			if selection == 9:
				$main_menu/info.text = "Change Capture The Refractor settings."
			
			if selection == 10:
				$main_menu/info.text = "Start the game with the current settings!"
			
			if selection == 11:
				$main_menu/info.text = "Return to the title screen."
			
			if Input.is_action_just_pressed("ui_accept"):
				if selection == 10:
		#			confirm_sfx.play()
					game_to_load = "res://data/gamemodes/CTR/main.tscn"
					$menu_accept_sfx.play()
					game_scene = load("res://data/gamemodes/CTR/ctr_main.tscn")
					game_scene_instance = game_scene.instance()
					$ctr_options_menu.set_visible(false)
					$main_menu.set_visible(false)
					$menu_bg.set_visible(false)
					$player_list.set_visible(false)
					game_active = true
					$"/root/MultiplayerGlobals".game_has_ended = false
					$main_game.add_child(game_scene_instance)
					
				
				if selection == 11:
		#			confirm_sfx.play()
					game_to_load = "res://data/main.tscn"
					$menu_accept_sfx.play()
					get_tree().change_scene(game_to_load)
			
			
			if selection == 5:
				if Input.is_action_just_pressed("ui_right"):
					$"/root/MultiplayerGlobals".p1_team+=1
					pass
					
				if Input.is_action_just_pressed("ui_left"):
					$"/root/MultiplayerGlobals".p1_team-=1
					pass
					
			if selection == 6:
				if Input.is_action_just_pressed("ui_right"):
					$"/root/MultiplayerGlobals".p2_team+=1
					pass
					
				if Input.is_action_just_pressed("ui_left"):
					$"/root/MultiplayerGlobals".p2_team-=1
					pass
			
			if selection == 7:
				if Input.is_action_just_pressed("ui_right"):
					$"/root/MultiplayerGlobals".p3_team+=1
					pass
					
				if Input.is_action_just_pressed("ui_left"):
					$"/root/MultiplayerGlobals".p3_team-=1
					pass
					
					
			if selection == 8:
				if Input.is_action_just_pressed("ui_right"):
					$"/root/MultiplayerGlobals".p4_team+=1
					pass
					
				if Input.is_action_just_pressed("ui_left"):
					$"/root/MultiplayerGlobals".p4_team-=1
					pass
			
			if selection == 9:
				if Input.is_action_just_pressed("ui_accept"):
					$menu_accept_sfx.play()
					$ctr_options_menu.set_visible(true)
					$main_menu.set_visible(false)
					$ctr_options_menu/ctr_options_list.select(0)
					$ctr_options_menu.selection = 0
					
			if selection == 0 and $"/root/MultiplayerGlobals".is_host == true or selection == 0 and $"/root/MultiplayerGlobals".offline_mode == true:
				if Input.is_action_just_pressed("ui_right"):
					if $"/root/MultiplayerGlobals".map_number < $"/root/MultiplayerGlobals".map_list.size()-1:
						$"/root/MultiplayerGlobals".map_number+=1
						
				if Input.is_action_just_pressed("ui_left"):
					if $"/root/MultiplayerGlobals".map_number > 0:
						$"/root/MultiplayerGlobals".map_number-=1
						
						
						
			if selection == 1:
				if Input.is_action_just_pressed("ui_right"):
					if $"/root/MultiplayerGlobals".player0_character < $"/root/MultiplayerGlobals".character_list.size()-1:
						$"/root/MultiplayerGlobals".player0_character+=1
					$main_menu/P1_Char.text = $"/root/MultiplayerGlobals".char_name_list[$"/root/MultiplayerGlobals".player0_character]
						
						
				if Input.is_action_just_pressed("ui_left"):
					if $"/root/MultiplayerGlobals".player0_character > 0:
						$"/root/MultiplayerGlobals".player0_character-=1
					$main_menu/P1_Char.text = $"/root/MultiplayerGlobals".char_name_list[$"/root/MultiplayerGlobals".player0_character]
						
			if selection == 2:
				if Input.is_action_just_pressed("ui_right"):
					if $"/root/MultiplayerGlobals".player1_character < $"/root/MultiplayerGlobals".character_list.size()-1:
						$"/root/MultiplayerGlobals".player1_character+=1
					$main_menu/P1_Char2.text = $"/root/MultiplayerGlobals".char_name_list[$"/root/MultiplayerGlobals".player1_character]
						
						
				if Input.is_action_just_pressed("ui_left"):
					if $"/root/MultiplayerGlobals".player1_character > 0:
						$"/root/MultiplayerGlobals".player1_character-=1
					$main_menu/P1_Char2.text = $"/root/MultiplayerGlobals".char_name_list[$"/root/MultiplayerGlobals".player1_character]
						
						
						
			if selection == 3:
				if Input.is_action_just_pressed("ui_right"):
					if $"/root/MultiplayerGlobals".player2_character < $"/root/MultiplayerGlobals".character_list.size()-1:
						$"/root/MultiplayerGlobals".player2_character+=1
					$main_menu/P1_Char3.text = $"/root/MultiplayerGlobals".char_name_list[$"/root/MultiplayerGlobals".player2_character]
						
						
				if Input.is_action_just_pressed("ui_left"):
					if $"/root/MultiplayerGlobals".player2_character > 0:
						$"/root/MultiplayerGlobals".player2_character-=1
					$main_menu/P1_Char3.text = $"/root/MultiplayerGlobals".char_name_list[$"/root/MultiplayerGlobals".player2_character]
						
						
						
			if selection == 4:
				if Input.is_action_just_pressed("ui_right"):
					if $"/root/MultiplayerGlobals".player3_character < $"/root/MultiplayerGlobals".character_list.size()-1:
						$"/root/MultiplayerGlobals".player3_character+=1
						$main_menu/P1_Char4.text = $"/root/MultiplayerGlobals".char_name_list[$"/root/MultiplayerGlobals".player3_character]
						
						
				if Input.is_action_just_pressed("ui_left"):
					if $"/root/MultiplayerGlobals".player3_character > 0:
						$"/root/MultiplayerGlobals".player3_character-=1
						$main_menu/P1_Char4.text = $"/root/MultiplayerGlobals".char_name_list[$"/root/MultiplayerGlobals".player3_character]
						
						
					pass
				
				
				
func end_of_selection():
	pass














