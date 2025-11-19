extends Spatial
var track_name_timer = 0.5
var view_node = preload("res://data/system/view_p1.tscn")
var view_node2 = preload("res://data/system/view_p2.tscn")
var view_node3 = preload("res://data/system/view_p3.tscn")
var view_node4 = preload("res://data/system/view_p4.tscn")

var map_to_load = null
var map_loading = 0
var map_loaded = false
var player_node = preload("res://data/code/Base_Gameplay/Base_Player/Player.tscn")
var player_instance = null
var player = null
var current_map = null
var load_players = false
var spawned_players = -1
var spawn_timer = 0.5
var splitscreen = true
var container1 = null
var container2 = null
var container3 = null
var container4 = null
var ctr_music = []
var current_song = null
var current_song_name = "null"
var music_timer = 5
var time_limit_seconds = 00
var time_limit_minutes = 10
var fade_out = false
var alpha = 0.00
#var results_screen = "res://data/gui/results_screen.tscn"
var pirate_score = 0
var digger_score = 0
var system_score = 0
var score_limit = 99

var current_player1 = null
var current_player2 = null
var current_player3 = null
var current_player4 = null

var current_screen1 = null
var current_screen2 = null
var current_screen3 = null
var current_screen4 = null
var unloaded = false
var results_screen = "res://data/gui/results_screen.tscn"
var results_screen_instance = null
var results_screen_node = null
var server = null
var client = null
var hosting = false
var current_players = -1
signal despawn_players
var nickname = "Lul"
#var puppet_node = preload("res://data/Base_Gameplay/Puppet_Player/puppet_player.tscn")
var track_num = 0
# Player info, associate ID to data
var player_info = {}

var my_info

# Declare member variables here. Examples:
# var a = 2
# var b = "text"
var port = 0
var ip = 0
var max_players = 4
var check_players_timer = 1
var song_name = "null"
# Called when the node enters the scene tree for the first time.
func _ready():
	$"/root/MultiplayerGlobals".free_roam = true
	# Info we send to other players
	var my_info = { name = $"/root/MultiplayerGlobals".nickname, favorite_color = Color8(255, 0, 255) }
	
	get_tree().connect("network_peer_connected", self, "_alt_player_connected")
	
	get_tree().connect("network_peer_disconnected", self, "_player_disconnected")
	
	get_tree().connect("connected_to_server", self, "_connected_ok")
	
	get_tree().connect("connection_failed", self, "_connected_fail")
	
	get_tree().connect("server_disconnected", self, "_server_disconnected")
	
	
	
	
	$"/root/MultiplayerGlobals".system_team_score = 0
	$"/root/MultiplayerGlobals".digger_team_score = 0
	$"/root/MultiplayerGlobals".pirate_team_score = 0
	
	unloaded = false
	$"/root/Cleanup".connect("freeing_orphans", self, "_free_if_orphaned")
	
	$"/root/MultiplayerGlobals".gamemode = "Free Roam"
	$fade.modulate = Color(1,1,1,alpha)
	time_limit_minutes = $"/root/MultiplayerGlobals".time_limit
	time_limit_seconds = 1
	

	
	map_to_load = load("res://data/Assets/models/maps/free_roam.tscn")
	container1 = get_node_or_null("player1_container")
	container2 = get_node_or_null("player2_container")
	container3 = get_node_or_null("player3_container")
	container4 = get_node_or_null("player4_container")
	
#	if "res://data/models/maps/The_Sub_Gate_of_Lake_Jyun/ST14 - Lake Jyun Sub-Gate.tscn" in map_to_load:
#		$"/root/MultiplayerGlobals".creepy_music = true
#		$"/root/MultiplayerGlobals".random_music = false
	
	randomize()
#	if $"/root/MultiplayerGlobals".random_music == true and $"/root/MultiplayerGlobals".creepy_music == false:
#		current_song = load($"/root/MultiplayerGlobals".music_slots[randi()%$"/root/MultiplayerGlobals".music_slots.size()-1])
#		$music_node.set_stream(current_song)
#		$current_track.text = str($music_node.get_stream())
#		$music_node.play()
#
#	if $"/root/MultiplayerGlobals".random_music == false and $"/root/MultiplayerGlobals".creepy_music == true:
#		current_song = load($"/root/MultiplayerGlobals".creepy_music_slots[randi()%$"/root/MultiplayerGlobals".creepy_music_slots.size()-1])
#		$music_node.set_stream(current_song)
#		$current_track.text = str($music_node.get_stream())
#		$music_node.play()
	
	
	$"/root/MultiplayerGlobals".track_node = get_node("music_node")
	print("Current music node is "+str($"/root/MultiplayerGlobals".track_node))
	
	
	
	
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Music"), $"/root/MultiplayerGlobals".music_volume)
	AudioServer.set_bus_volume_db(AudioServer.get_bus_index("SFX"), $"/root/MultiplayerGlobals".sfx_volume)
	load_map()
	
	
	if load_players == true:
		spawn_player()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if $"/root/MultiplayerGlobals".offline_mode == true:
		splitscreen = true
	
	if $"/root/MultiplayerGlobals".offline_mode == false:
		if $"/root/MultiplayerGlobals".is_host == true:
			$"/root/MultiplayerGlobals".time_limit_minutes = time_limit_minutes
			$"/root/MultiplayerGlobals".time_limit_seconds = time_limit_seconds
			
		if $"/root/MultiplayerGlobals".is_client == true:
			time_limit_minutes = $"/root/MultiplayerGlobals".time_limit_minutes
			time_limit_seconds = $"/root/MultiplayerGlobals".time_limit_seconds
			
		
		pass
#	if $"/root/MultiplayerGlobals".is_host == true and $"/root/MultiplayerGlobals".is_client == true:
#
#		print("Warning : User is both Host and Client at the same time, this is not allowed. ")
#		get_tree().change_scene("res://data/system/Error_Window.tscn")
	
	
	
	if Input.is_action_just_pressed("hit_the_player"):
#		$"/root/MultiplayerGlobals".system_team_score = 99
#		$"/root/MultiplayerGlobals".is_client = true
#		$"/root/MultiplayerGlobals".is_host = true
		pass
#	print($"/root/MultiplayerGlobals".number_of_players)
	
	if $"/root/MultiplayerGlobals".number_of_players == 0:
		splitscreen = false
	
	if $"/root/MultiplayerGlobals".number_of_players > 0:
		splitscreen = true
	

	
	
	digger_score = $"/root/MultiplayerGlobals".digger_team_score
	pirate_score = $"/root/MultiplayerGlobals".pirate_team_score
	system_score = $"/root/MultiplayerGlobals".system_team_score
	score_limit = $"/root/MultiplayerGlobals".score_limit
	
	if $"/root/MultiplayerGlobals".use_score_limit == true:
		if system_score >= score_limit or digger_score >= score_limit or pirate_score >= score_limit:
			$"/root/MultiplayerGlobals".end_game = true
			fade_out = true
	
	if fade_out == true:
		if unloaded == false:
			despawn_mobs()
		print("Unloading mobs...")
		emit_signal("despawn_players")
		$fade.modulate = Color(1,1,1,alpha)
		if alpha < 1.00:
			alpha+=0.5*delta
		
		if alpha > 1:
			alpha = 1.00
			if $"/root/MultiplayerGlobals".game_has_ended == false:
				fade_out = false
				alpha = 0.001
				$"/root/MultiplayerGlobals".game_has_ended = true
			
			if $"/root/MultiplayerGlobals".game_has_ended == true:
				if results_screen == null:
					queue_free()
			get_tree().network_peer = null
			get_tree().change_scene(results_screen)
#	if results_screen_node == null:
#		results_screen_instance = results_screen.instance()
#		results_screen_node = add_child(results_screen_instance)
	
	
	if $"/root/MultiplayerGlobals".use_time_limit == true:
		if time_limit_minutes > -1 and time_limit_seconds < 10:
			$time_limit.text = str(time_limit_minutes)+":0"+str(round(time_limit_seconds))
			
		if time_limit_minutes > -1 and time_limit_seconds > 9:
			$time_limit.text = str(time_limit_minutes)+":"+str(round(time_limit_seconds))
			
		if time_limit_minutes > -1:
			time_limit_seconds-=1*delta
			
			if time_limit_seconds < 0:
				time_limit_minutes-=1
				time_limit_seconds = 59
		
		if time_limit_minutes < 1:
			if time_limit_seconds < 1:
				$"/root/MultiplayerGlobals".end_game = true
				fade_out = true
		
		
		if $time_limit.is_visible() == false:
			$time_limit.set_visible(true)
	
	if $"/root/MultiplayerGlobals".use_time_limit == false:
		if $time_limit.is_visible() == true:
			$time_limit.set_visible(false)
	
	if music_timer > 0.00:
		music_timer-=1*delta
		
	
	if music_timer < 0.01 and $"/root/MultiplayerGlobals".random_music == true and $"/root/MultiplayerGlobals".creepy_music == false:
		print("Checking music...")
		if $music_node.is_playing() == false:
			print("Loading new track...")
			track_num = randi()%$"/root/MultiplayerGlobals".music_slots.size()
			print("Track num is "+str(track_num))
			current_song = $"/root/MultiplayerGlobals".music_slots[track_num]
			
			$music_node.set_stream(current_song)
			
			song_name = str($"/root/MultiplayerGlobals".music_titles[track_num]).trim_suffix(".ogg, ]")
			$current_track.text = song_name.trim_prefix("[")
			print("Track has changed to "+$current_track.text+"...")
			print($current_track.text+" has finished loading...")
			$music_node.play()
			print("Now playing "+$current_track.text+"!")
			
		music_timer = 5
		
		
	if music_timer < 0.01 and $"/root/MultiplayerGlobals".creepy_music == true and $"/root/MultiplayerGlobals".random_music == false:
		print("Checking creepy music...")
		if $music_node.is_playing() == false:
			print("Loading new track...")
			track_num = randi()%$"/root/MultiplayerGlobals".creepy_music_slots.size()
			print("Track num is "+str(track_num))
			current_song = $"/root/MultiplayerGlobals".creepy_music_slots[track_num]
			
			$music_node.set_stream(current_song)
			
			song_name = str($"/root/MultiplayerGlobals".creepy_music_titles[track_num]).trim_suffix(".ogg, ]")
			$current_track.text = song_name.trim_prefix("[")
			print("Track has changed to "+$current_track.text+"...")
			print($current_track.text+" has finished loading...")
			$music_node.play()
			print("Now playing "+$current_track.text+"!")
			
		music_timer = 5
		
		
	
	if spawn_timer > 0.00:
		spawn_timer-=1*delta
	
	if spawn_timer < 0.01:
		if spawned_players < $"/root/MultiplayerGlobals".number_of_players and load_players == true:
			spawned_players+=1
			spawn_player()
			print("Spawned players is now : "+str(spawned_players))
			
			spawn_timer = 1
	
	if track_name_timer > 0.00:
		track_name_timer-=1*delta
	
	if track_name_timer < 0.01:
		$team_badges_node/system_score.text = str($"/root/MultiplayerGlobals".system_team_score)
		$team_badges_node/pirate_score.text = str($"/root/MultiplayerGlobals".pirate_team_score)
		$team_badges_node/digger_score.text = str($"/root/MultiplayerGlobals".digger_team_score)
		
#		$current_track.text = "Track : "+str($music_node.stream.resource_path.get_file().get_basename())
		track_name_timer = 0.5
	pass

func load_map():
	print("Loading Map...")
	current_map = map_to_load.instance()
	add_child(current_map)
	load_players = true
	$team_badges_node.set_visible(true)

func spawn_player():
	print("Loading a Player...")
	if $"/root/MultiplayerGlobals".offline_mode == true:
		if not player_node == null and load_players == true:
			#^ Mainly used for splitscreen, for netplay stick to modifying the player
			#array in multiplayer globals otherwise things will break.
			if splitscreen == true:
				if current_player1 == null:
					current_player1 = player_node.instance()
				
	#			current_player1.connect("despawn_players", self, "_remove_me")
				current_player1.p1 = 0
				current_player1.p2 = -99
				current_player1.p3 = -99
				current_player1.p4 = -99
				current_player1.nickname = "Player 1"
				current_player1.team = $"/root/MultiplayerGlobals".p1_team
				current_player1.current_character = $"/root/MultiplayerGlobals".char_name_list[$"/root/MultiplayerGlobals".player0_character]
				
				
				
				if current_player2 == null:
					current_player2 = player_node.instance()
	#			current_player2.connect("despawn_players", self, "_remove_me")
				current_player2.p1 = -99
				current_player2.p2 = 1
				current_player2.p3 = -99
				current_player2.p4 = -99
				current_player2.nickname = "Player 2"
				current_player2.team = $"/root/MultiplayerGlobals".p2_team
				current_player2.current_character = $"/root/MultiplayerGlobals".char_name_list[$"/root/MultiplayerGlobals".player1_character]
				
				if $"/root/MultiplayerGlobals".number_of_players > 1:
					if current_player3 == null:
						current_player3 = player_node.instance()
		#			current_player3.connect("despawn_players", self, "_remove_me")
					current_player3.p1 = -99
					current_player3.p2 = -99
					current_player3.p3 = 2
					current_player3.p4 = -99
					current_player3.team = $"/root/MultiplayerGlobals".p3_team
					current_player3.nickname = "Player 3"
					current_player3.current_character = $"/root/MultiplayerGlobals".char_name_list[$"/root/MultiplayerGlobals".player2_character]
				
				if $"/root/MultiplayerGlobals".number_of_players > 2:
					if current_player4 == null:
						current_player4 = player_node.instance()
		#			current_player4.connect("despawn_players", self, "_remove_me")
					current_player4.p1 = -99
					current_player4.p2 = -99
					current_player4.p3 = -99
					current_player4.p4 = 3
					current_player4.team = $"/root/MultiplayerGlobals".p4_team
					current_player4.nickname = "Player 4"
					current_player4.current_character = $"/root/MultiplayerGlobals".char_name_list[$"/root/MultiplayerGlobals".player3_character]
				
				
				if current_screen1 == null:
					current_screen1 = view_node.instance()
				current_screen1.set_as_audio_listener(true)
			
				if $"/root/MultiplayerGlobals".number_of_players > 0:
					if current_screen2 == null:
						current_screen2 = view_node2.instance()
				
				if $"/root/MultiplayerGlobals".number_of_players > 1:
					if current_screen3 == null:
						current_screen3 = view_node3.instance()
				
				if $"/root/MultiplayerGlobals".number_of_players > 2:
					if current_screen4 == null:
						current_screen4 = view_node4.instance()
						current_screen4.set_as_audio_listener(true)
				
				
				if spawned_players == 0:
					current_screen1.add_child(current_player1)
					var _screen1 = container1.add_child(current_screen1)
					$player1_container._set_position(Vector2(0,0))
					if $"/root/MultiplayerGlobals".number_of_players > 0:
						spawned_players+=1
				
				if spawned_players == 1:
					current_screen2.add_child(current_player2)
	#				current_screen2.set_parent($player2_container)
					var _screen2 = container2.add_child(current_screen2)
					$player2_container._set_position(Vector2(961,0))
					if $"/root/MultiplayerGlobals".number_of_players > 1:
						spawned_players+=1
					
					
				if spawned_players == 2:
					current_screen3.add_child(current_player3)
	#				current_screen3.set_parent($player3_container)
					var _screen3 = container3.add_child(current_screen3)
					$player3_container._set_position(Vector2(0,541))
					if $"/root/MultiplayerGlobals".number_of_players > 2:
						spawned_players+=1
					
				if spawned_players == 3:
					current_screen4.add_child(current_player4)
					var _screen4 = container4.add_child(current_screen4)
					$player4_container._set_position(Vector2(961,541))
					if $"/root/MultiplayerGlobals".number_of_players == 3:
						spawned_players+=1
		
		
			if splitscreen == false:
				var current_player = player_node.instance()
				current_player.inside_ruin = true
				current_player.p1 = 0
				current_player.p2 = -99
				current_player.p3 = -99
				current_player.p4 = -99
				current_player.nickname = "Player 1"
				current_player.team = $"/root/MultiplayerGlobals".p1_team
				current_player.current_character = $"/root/MultiplayerGlobals".char_name_list[$"/root/MultiplayerGlobals".player0_character]
				add_child(current_player)
				current_players+=1
				
				if current_players >= max_players:
					load_players = false
		
	if $"/root/MultiplayerGlobals".offline_mode == false:
		Network.instance_player(get_tree().get_network_unique_id())
		if $"/root/MultiplayerGlobals".is_host == true:
			$"/root/MultiplayerGlobals".set_network_master(1)
		
		if $"/root/MultiplayerGlobals".is_client == true:
			$"/root/MultiplayerGlobals".set_network_master(1)
		
		load_players = false
	

	


func despawn_mobs():
	if unloaded == false:
		
		
		if not current_player1 == null:
			current_player1.ko_node = null
			current_player1.queue_free()
			
		if not current_player2 == null:
			current_player2.ko_node = null
			current_player2.queue_free()
		
		if not current_player3 == null:
			current_player3.ko_node = null
			current_player3.queue_free()
		
		if not current_player4 == null:
			current_player4.ko_node = null
			current_player4.queue_free()
		
		if not current_screen1 == null:
			current_screen1.queue_free()
			
		if not current_screen2 == null:
			current_screen2.queue_free()
			
		if not current_screen3 == null:
			current_screen3.queue_free()
			
		if not current_screen4 == null:
			current_screen4.queue_free()
		
		current_map.queue_free()
		
		unloaded = true
	
	

func _free_if_orphaned():
	print("Removing Main.tscn")
	queue_free()



	
	
#func _alt_player_connected(id) -> void:
#	print("Player " +str(id) + " has connected!")
#	Network.instance_player(id)
	
#func instance_host(id):
#	if $"/root/MultiplayerGlobals".dedicated_server == false:
#		Network.instance_player(id)
#	pass
	
	
	
	
	
