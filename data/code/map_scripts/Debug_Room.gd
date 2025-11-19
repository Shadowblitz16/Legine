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
var splitscreen = false
var container1 = null
var container2 = null
var container3 = null
var container4 = null
var debug_music = []
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	print("Debug room has finished loading...")
	load_players = true
#	spawn_player()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass

func spawn_player():
	print("Loading a Player...")
	if not player_node == null and load_players == true:
		#^ Mainly used for splitscreen, for netplay stick to modifying the player
		#array in multiplayer globals otherwise things will break.
		if splitscreen == true:
			
			var current_player1 = player_node.instance()
			current_player1.p1 = 0
			current_player1.p2 = -99
			current_player1.p3 = -99
			current_player1.p4 = -99
			current_player1.team = $"/root/MultiplayerGlobals".p1_team
			current_player1.current_character = "MML2RollMR"
			
			
			
			
			var current_player2 = player_node.instance()
			current_player2.p1 = -99
			current_player2.p2 = 1
			current_player2.p3 = -99
			current_player2.p4 = -99
			current_player2.nickname = "Player 2"
			current_player2.team = $"/root/MultiplayerGlobals".p2_team
			current_player2.current_character = "MML2TronMR"
			
			
			var current_player3 = player_node.instance()
			current_player3.p1 = -99
			current_player3.p2 = -99
			current_player3.p3 = 2
			current_player3.p4 = -99
			current_player3.team = $"/root/MultiplayerGlobals".p3_team
			current_player3.nickname = "Player 3"
			current_player3.current_character = "MML2MegamanMR"
			
			
			
			var current_player4 = player_node.instance()
			current_player4.p1 = -99
			current_player4.p2 = -99
			current_player4.p3 = -99
			current_player4.p4 = 3
			current_player4.team = $"/root/MultiplayerGlobals".p4_team
			current_player4.nickname = "Player 4"
			current_player4.current_character = "MML2TeiselMR"
			
			
			
			var current_screen1 = view_node.instance()
			current_screen1.set_as_audio_listener(true)
			
			var current_screen2 = view_node2.instance()
			
			
			var current_screen3 = view_node3.instance()
			
			
			var current_screen4 = view_node4.instance()
			current_screen4.set_as_audio_listener(true)
			
			
			if spawned_players == 0:
				current_screen1.add_child(current_player1)
				var screen1 = container1.add_child(current_screen1)
				$player1_container._set_position(Vector2(0,0))
#				spawned_players+=1
			
			if spawned_players == 1:
				current_screen2.add_child(current_player2)
#				current_screen2.set_parent($player2_container)
				var screen2 = container2.add_child(current_screen2)
				$player2_container._set_position(Vector2(961,0))
				
				
			if spawned_players == 2:
				current_screen3.add_child(current_player3)
#				current_screen3.set_parent($player3_container)
				var screen3 = container3.add_child(current_screen3)
				$player3_container._set_position(Vector2(0,541))
#				spawned_players+=1
				
			if spawned_players == 3:
				current_screen4.add_child(current_player4)
				var screen4 = container4.add_child(current_screen4)
				$player4_container._set_position(Vector2(961,541))
#				spawned_players+=1
	
	
		if splitscreen == false:
			var current_player = player_node.instance()
			current_player.inside_ruin = true
			current_player.p1 = 0
			current_player.p2 = -99
			current_player.p3 = -99
			current_player.p4 = -99
			current_player.p_text = "_p1"
			current_player.team = $"/root/MultiplayerGlobals".p1_team
			current_player.current_character = "MML2RollMR"
			add_child(current_player)
			load_players = false
#
#
			spawned_players+=1
			pass
