extends Spatial
###########################################################################################################
#Warning these are default system/game variables for many base classes, mod authors should make their own #
#globals node to store any globals they need for their project it is highly advised to leave these alone! #
#It is also highly advised to not define your own variables here, any mods should use their own variable  #
#management, however feel free to read from these variables if your objects/classes need them, just do    #
#not write data to them! Doing so may break compatibilitiy with the base game or other mods.              #
###########################################################################################################

var test_variable = false

#Network Settings
#Time in milliseconds before allowing data to be sent or retrieved
#Setting it too low will lag your network! There's probably a better way to handle this...
var net_input_delay = 16

#Host wait time in milliseconds before accepting data per frame setting this too low
#will lag yoor cpu and network, this probably could be handled better as well.
var host_wait_timer = 2
#The above line is not implemented yet, it will only be implemented if issues occur

#Host Settins
var max_players = 16
var port = 5030
var wait_in_lobby = 0
var game_has_ended = true
var game_instance = null

#Client Settings
var large_distance = false
var nickname = "Player"
var target_ip = "127.0.0.1"
var client_name = "null"
var host_name = "null"
var is_client = false
var is_host = false

#Host Side Array
var client_nodes = []
var puppets = []
var waypoint_id = [[]]
var max_waypoints = 31
var current_waypoint = 0
var waypoint_array0 = []
var waypoint_array1 = []
var waypoint_array2 = []
var waypoint_array3 = []
var waypoint_array4 = []
var waypoint_array5 = []
var waypoint_array6 = []
var waypoint_array7 = []
var real_waypoint_number = -1

#Client side array
var other_players = []

var character_list = []
var char_name_list = []
var pirate_character_list = ["res://data/Assets/models/characters/MML2_Models/MML2TronMR.tscn"]
var digger_character_list= ["res://data/Assets/models/characters/MML2_Models/MML2MegamanMR.tscn"]
var system_character_list = ["res://data/Assets/models/characters/MML2_Models/Yuna_MP.tscn"]

var player_model_array = []
var parties = []
#Splitscreen settings
var gamepad_array = null #Setup the array to hold gamepads ahead of time.
var player_number = 0 #Helps keep track of splitscreen players
var screen_array = [] #Add screens to this array, do not exceed 4 screens
#it is not supported and will crash or break the game, splitscreen should work 
#in netplay, but it has not been tested yet.

#Character models will be added to an array eventually, use these to select them.
#0 Is Megaman
#1 is Roll
#2 is Tron
#3 is Teisel

var player0_character = 0
var player1_character = 1
var player2_character = 2
var player3_character = 3

#Teams for splitscreen players
#0 Digger Team
#1 Pirate Team
#3 Carbon Team
#4 System/Reaverbot team
var p1_team = 0
var p2_team = 1
var p3_team = 0
var p4_team = 1


var number_of_players = 0 #Number of players for splitscreen, 0 is normal 
#1 or higher splits the screen, only 0-3 is supported

var current_players = 0 #Current number of loaded players for spitscreen
#and netplay

var player_array = [] #Array for dealing with player data, player nodes
#add themselves automatically to this array and remove themselves when leaving
#the game. You can use this to keep track of quest upgrades and story progression
#during the netplay/splitscreen game.

var main_node = null
var debug = false
var debug_mobs = false
var sub_debug = false
var play_character_theme_songs = false #Whether to play character theme songs 
#or not when they're the last player standing.
var sfx_volume = 6
var music_volume = -12
var voice_volume = 0
var music_node = null
var music_slots = []
var creepy_music_slots = []
var allow_reaverbot_lights = true #Whether to allow reaverbot eyes to act as light 
#sources or not.
var track_node = null
var track = "Null"
var dramatic_music = true #Whether to play music client side when your 
#team is starting to lose


#GUI Data used for client side HP GUI.
var gui_node = null
var hp = 0
var maxhp = 0
var life_shield = 1


#Server Settings
#Game Mode Settings
var disable_knockdown = false #Used for changing the gameplay to be a more classic platformer style.
var disable_hit_state = false #Used for making the damage more tomb raider like.
var map_list = ["res://data/Assets/models/maps/Debug/Debug_Room.tscn","res://data/Assets/Test_Maps/heightmap_based_maps/Train_island/train_island.tscn","res://data/Assets/Test_Maps/heightmap_based_maps/test_terrain.tscn","res://data/Assets/models/maps/The_Sub_Gate_of_Lake_Jyun/ST14 - Lake Jyun Sub-Gate.tscn","res://data/Assets/models/maps/MML1/The_Sub_Gate_of_Cardon/ST0E_-_Cardon_Sub-Gate.tscn","res://data/Assets/Test_Maps/MAPPR.tscn","res://data/Assets/models/maps/City_Trial/city_trial.tscn","res://data/Assets/Test_Maps/MAPDR.tscn","res://data/Assets/tile_sets/ST10_and_ST05_tiles.tscn"]
var coop_map_list = ["res://data/Assets/Test_Maps/Kito_Falls.tscn","res://data/Assets/Test_Maps/Kito_Falls.tscn"]
var FR_map_list = ["res://data/gamemodes/Free_Roam/free_roam_main.tscn","res://data/gamemodes/Free_Roam/free_roam_main.tscn"]

var map_number = 0
var map_to_load = map_list[map_number]

var mob_array = []

var pvp = true
var gamemode = "Null"
var time_limit = 10
var default_time_limit = 10
var score_limit = 3
var default_score_limit = 3
var use_time_limit = true
var use_score_limit = true
var mob_respawn_timer = 60
var creepy_music = false
var random_music = true

var spawn_node = [] #Free roam or non team based spawn_nodes

#Team Based Spawnnodes
var pirate_spawn_node = []
var digger_spawn_node = []
var carbon_spawn_node = []
var system_spawn_node = []

var reaverbots_can_use_doors = true
var versus = false
var eden_event = false
var pirate_team_hp = 100
var digger_team_hp = 100
var carbon_team_hp = 100
var system_team_hp = 100

var pirate_team_score = 0
var digger_team_score = 0
var carbon_team_score = 0
var system_team_score = 0

var liberation_zone = "Null"
var liberation = false
var capture_node_count = 0
var liberation_progress = 0
var music_player = true

#Capture The Refractor Variables
var refractor_array = [] #Number of refractors in a CTR match, usually only 1
#but why limit people? So any CTR refractors placed in a map are added to this list
#so CTR can keep track of them.

#Launcher Data
var gamepack_array = []
var mod_array = []
var game_name = null
var game_description = null
var game_icon = null
var game_path = null



#Lighting
var day_cycle = true  #Whether day and night is enabled or not.
var sky_rotation_speed = 0.0027
var time_of_day_color = Color(0.98,0.98,1) #If day/night is enabled, controls sky hue.
var time_of_day_alpha = Color(0.98,0.98,1,1)
var time_of_day_texture_weight = 0
var current_lighting = null
var sun_id = null
var clock = null
var clock_text = "null"
var lamp_power = false
var enable_lights = true
var inside_ruin = false
var lighting_energy = 1.0
#Map Settings
var is_paused = false
var can_pause = true
var location = "????????????\n????????????"
var spawn_boss = true
var free_roam = false
var library_repaired = true
var police_repaired = true
var city_hall_repaired = true
var bank_repaired = true
var safe_to_explode = true
var fps = 60
var intermission_timer = 15
var force_jump_springs = false
var keys_have = 0
var debug_mob_timer = 5
var p1_cam_parent = null
var p2_cam_parent = null
var p3_cam_parent = null
var p4_cam_parent = null
var offline_mode = false
var max_group_count = 128
var current_group_count = 0
var lol = false
var dedicated_server = false
var net_sync_timer = 0.100 #This timer is local to this node
var start = false
var time_limit_minutes = 999
var time_limit_seconds = 59
var default_time_limit_minutes = 999
var default_time_limit_seconds = 59
var pause_time_node = null
var freeze_player = false
var sync_delay = 0
var end_game = false
var music_titles = []
var creepy_music_titles = []
var music_scan = []
var creepy_music_scan = []
var show_music = false
var has_joined_name = "Player 1"
var previous_text = "Player 1"
var freeze_timer = 1
var snow_processing = null
var rain_processing = null
var generate_waypoint_slots = true
#var parties = [1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32] #Used for making multiple mobs mobs aggro a single target

remote var remote_map setget remote_map_set
remote var remote_seconds setget remote_seconds_set
remote var remote_minutes setget remote_minutes_set

remote var remote_digger_score setget remote_digger_score_set
remote var remote_pirate_score setget remote_pirate_score_set
remote var remote_system_score setget remote_system_score_set
remote var remote_int_timer setget remote_int_timer_set

onready var mp_msg = $has_joined
onready var fail_sfx = $failure_sfx

func _ready():
	
#	rset_config("remote_map",1)
	OS.set_window_size(Vector2(854, 480))
#	print("Generating vehicle waypoint slots...")
#	while current_waypoint < max_waypoints:
#		waypoint_id.append([])
#		current_waypoint+=1
#		print(waypoint_id)
#	print("Waypoint slot generation has finished.")
	
	
	while current_group_count < max_group_count:
		
		current_group_count+=1
		pass
	

	
	print("Scanning Music directory...")

	
	
	var dir = Directory.new()
	dir.open("res://data/Assets/audio/music/")
	dir.list_dir_begin()
	while true:
		var file7 = dir.get_next()
		if file7 == "":
			break
		elif not file7.begins_with(".") and file7.ends_with(".import"):
			file7 = file7.split(".import")
			music_scan.append(load("res://data/Assets/audio/music/"+file7[0]))
			music_titles.append(file7)
	
	
	print("Scanning Vocals directory...")
	var dir2 = Directory.new()
	dir2.open("res://data/Assets/audio/music/vocal_tracks/")
	dir2.list_dir_begin()
	while true:
		var file2 = dir2.get_next()
		if file2 == "":
			break
		elif not file2.begins_with(".") and file2.ends_with(".import"):
			file2 = file2.split(".import")
			music_scan.append(load("res://data/Assets/audio/music/vocal_tracks/"+file2[0]))
			music_titles.append(file2)
#			print(file3[0])
#			print(creepy_music_scan)
	
#	print(music_slots)
#	print("Scan has finished, "+str(music_scan.size())+" music files found.")
	
	
	print("Scanning Creepy Music directory...")
	var dir3 = Directory.new()
	dir3.open("res://data/Assets/audio/music/creepy_music/")
	dir3.list_dir_begin()
	while true:
		var file3 = dir3.get_next()
		if file3 == "":
			break
		elif not file3.begins_with(".") and file3.ends_with(".import"):
			file3 = file3.split(".import")
			creepy_music_scan.append(load("res://data/Assets/audio/music/creepy_music/"+file3[0]))
			creepy_music_titles.append(file3)
#			print(file3[0])
#			print(creepy_music_scan)
			
			
#	dir2.close()
	
	creepy_music_slots = creepy_music_scan
	
	music_slots = music_scan
	
#	print(creepy_music_slots)
#	print("Scan has finished, "+str(creepy_music_scan.size())+" music files found.")
	
	
	character_list.append("res://data/Assets/models/characters/MML2_Models/MML2MegamanMR.tscn")
	
	char_name_list.append("MML2MegamanMR")
	
	character_list.append("res://data/Assets/models/maps/Debug/MML2RollMR/MML2RollMR.tscn")
	
	char_name_list.append("MML2RollMR")
	
	character_list.append("res://data/Assets/models/characters/MML2_Models/MML2TronMR.tscn")
	
	char_name_list.append("MML2TronMR")
	
	character_list.append("res://data/Assets/models/characters/MML2_Models/MML2TeiselMR.tscn")
	
	char_name_list.append("MML2TeiselMR")
	
	character_list.append("res://data/Assets/models/characters/MML2_Models/MML2BadMegaman.tscn")
	
	char_name_list.append("MML2BadMegaman")
	
	character_list.append("res://data/Assets/models/characters/MML2_Models/Yuna_MP.tscn")
	
	char_name_list.append("Yuna_MP")
	
	
	character_list.append("res://data/Assets/models/characters/MML1_Models/combined_model/AllCharacters.tscn")
	
	char_name_list.append("MML1_Characters")
	
	
	
	digger_character_list.append("res://data/Assets/models/maps/Debug/MML2RollMR/MML2RollMR.tscn")
	
	
	pirate_character_list.append("res://data/Assets/models/characters/MML2_Models/MML2TeiselMR.tscn")
	pirate_character_list.append("res://data/Assets/models/characters/MML2_Models/MML2BadMegaman.tscn")
	
	system_character_list.append("res://data/Assets/models/characters/MML2_Models/Yuna_MP.tscn")
	
	
	
	gamepad_array = Input.get_connected_joypads()
	pass


func _process(delta):
	if generate_waypoint_slots == true:
		waypoint_id = [[]]
		while current_waypoint < max_waypoints:
			waypoint_id.append([])
			current_waypoint+=1
			print(waypoint_id)
		generate_waypoint_slots = false
		print("Waypoint slot generation has finished.")
	
	
	
	if freeze_timer > 0.00:
		freeze_timer-=1*delta
		can_pause = false
	
	if freeze_timer < 0.01:
		can_pause = true
	
	$has_joined.text = has_joined_name+" has joined the game!"
	
	if not $has_joined.text == previous_text:
		$join_sfx.play()
		$has_joined.draw_time = 5
		$has_joined.set_visible(true)
		
		previous_text = $has_joined.text
		pass
		
	
	if time_limit_seconds < 0.5 and time_limit_minutes < 1:
		end_game = true
	
	if gamemode == "CTR":
		if get_tree().is_network_server() == true:
			map_to_load = map_list[map_number]
		
		if offline_mode == true:
			map_to_load = map_list[map_number]
		
	
	if gamemode == "Co-op":
		if get_tree().is_network_server() == true:
			map_to_load = coop_map_list[map_number]
		
		if offline_mode == true:
			map_to_load = coop_map_list[map_number]
			
			
	if gamemode == "Free Roam":
		if get_tree().is_network_server() == true:
			map_to_load = FR_map_list[map_number]
		
		if offline_mode == true:
			map_to_load = FR_map_list[map_number]
			free_roam = true
		
	
	
	
	
#	var game_mode_array = ["Co-op","CTR","Pirates Vs Diggers","Carbons VS System","Doomsday","Free Roam"]
	
	
	
	
	
	if safe_to_explode == true:
		fps = Engine.get_frames_per_second()
	
	if fps < 30:
		safe_to_explode = false
		fps = Engine.get_frames_per_second()
	
	if fps > 30:
		safe_to_explode = true
		fps = Engine.get_frames_per_second()
	
	if score_limit < 1:
		score_limit = 1
	
	if time_limit < 1:
		time_limit = 1
	
	if number_of_players > 3:
		number_of_players = 3
	
	if number_of_players < 1:
		number_of_players = 0
	
	
	
	if debug_mob_timer < 0.01:
		print(str(mob_array))
		print("Displaying Current parties...")
		debug_mob_timer = 5
	else:
		debug_mob_timer-=1*delta


	if net_sync_timer > 0.00:
		net_sync_timer-=1*delta
		
	if net_sync_timer < 0.01:
		net_sync()
#		music_slots = music_scan
		net_sync_timer = 0.024



func instance_node_at_location(node: Object, parent: Object,location: Vector3) -> Object:
	var node_instance = instance_node(node, parent)
	return node_instance
	
	pass



func instance_node(node: Object, parent: Object) -> Object:
	var node_instance = node.instance()
	parent.add_child(node_instance)
	return node_instance
	
	
	
	
	
	
	pass

func net_sync():
	
#	print(music_slots)
	
	if is_client == true and start == true:
		set_network_master(1,true)
		start = false
	
	if get_tree().is_network_server() == true:
		rset("remote_map",map_to_load)
#		print(map_to_load)
		rset("remote_seconds",time_limit_seconds)
		rset("remote_minutes",time_limit_minutes)
		
		if sync_delay < 0.01:
			rset("remote_digger_score",digger_team_score)
			rset("remote_pirate_score",pirate_team_score)
			rset("remote_system_score",system_team_score)
			rset("remote_int_timer",intermission_timer)
	pass

func remote_map_set(newmap):
	if not is_network_master():
		map_to_load = newmap
		print(str(map_to_load))
	pass


func remote_seconds_set(newseconds):
	if not is_network_master():
		time_limit_seconds = newseconds
		pass
	pass



func remote_minutes_set(newminutes):
	if not is_network_master():
		time_limit_minutes = newminutes
		pass
	pass



func remote_digger_score_set(newscore):
	if not is_network_master():
		digger_team_score = newscore
		pass


func remote_pirate_score_set(newscore2):
	if not is_network_master():
		pirate_team_score = newscore2
		pass
	

func remote_system_score_set(newscore3):
	if not is_network_master():
		system_team_score = newscore3
		pass


func remote_int_timer_set(newtimer):
	if not is_network_master():
		intermission_timer = newtimer+1
	pass










