extends Control
var pirate_score_num = 1
var digger_score_num = 1
var system_score_num = 1
var alpha = 1
var intermission_timer_seconds = 15
var parent = null
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	get_tree().network_peer = null
	parent = $"/root/MultiplayerGlobals".game_instance
	
	intermission_timer_seconds = $"/root/MultiplayerGlobals".intermission_timer
#	$"/root/MultiplayerGlobals"
	pirate_score_num = $"/root/MultiplayerGlobals".pirate_team_score
	digger_score_num = $"/root/MultiplayerGlobals".digger_team_score
	system_score_num = $"/root/MultiplayerGlobals".system_team_score
	$"/root/MultiplayerGlobals".digger_spawn_node = null
	$"/root/MultiplayerGlobals".pirate_spawn_node = null
	$"/root/MultiplayerGlobals".system_spawn_node = null
	$"/root/MultiplayerGlobals".digger_spawn_node = []
	$"/root/MultiplayerGlobals".pirate_spawn_node = []
	$"/root/MultiplayerGlobals".system_spawn_node = []
	$"/root/MultiplayerGlobals".spawn_node = null
	$"/root/MultiplayerGlobals".spawn_node = []
	$"/root/MultiplayerGlobals".player_array = null
	$"/root/MultiplayerGlobals".player_array = []
	$"/root/MultiplayerGlobals".current_players = 0
	$"/root/MultiplayerGlobals".mob_array = null
	$"/root/MultiplayerGlobals".mob_array = []
	$"/root/MultiplayerGlobals".waypoint_id.clear()
	$"/root/MultiplayerGlobals".generate_waypoint_slots = true
	
#	$"/root/MultiplayerGlobals".number_of_players = 0
	
	if digger_score_num > pirate_score_num and digger_score_num > system_score_num:
		$results_music.play()
	
	if pirate_score_num > digger_score_num and pirate_score_num > system_score_num:
		$pirates_win_music.play()
	
	if system_score_num > pirate_score_num and system_score_num > digger_score_num:
		$system_wins_music.play()
	
	if system_score_num == pirate_score_num and system_score_num == digger_score_num:
		$draw_music.play()
		$Winner_node.text = "Undecided..."
	
	$digger_score.text = str(digger_score_num)
	$pirate_score.text = str(pirate_score_num)
	$system_score.text = str(system_score_num)
	
	if pirate_score_num > system_score_num and pirate_score_num > digger_score_num:
		$Winner_node.text = "Pirates are victorious!"
		
	if digger_score_num > pirate_score_num and digger_score_num > system_score_num:
		$Winner_node.text = "Diggers are victorious!"
		
	if system_score_num > pirate_score_num and system_score_num > digger_score_num:
		$Winner_node.text = "The System is victorious!"
	
	
	$"/root/Cleanup".free_orphaned_nodes()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if intermission_timer_seconds > 0.01:
		intermission_timer_seconds-=1*delta
	
	if intermission_timer_seconds < 0.01:
		if $"/root/MultiplayerGlobals".gamemode == "CTR":
			digger_score_num = 0
			pirate_score_num = 0
			system_score_num = 0
			$"/root/MultiplayerGlobals".pirate_team_score = 0
			$"/root/MultiplayerGlobals".digger_team_score = 0
			$"/root/MultiplayerGlobals".pirate_team_score = 0
			$"/root/MultiplayerGlobals".end_game = false
#			parent.game_active = true
#			queue_free()
			get_tree().change_scene("res://data/gamemodes/CTR/ctr_host_menu.tscn")
			
		if $"/root/MultiplayerGlobals".gamemode == "Free Roam":
			digger_score_num = 0
			pirate_score_num = 0
			system_score_num = 0
			$"/root/MultiplayerGlobals".pirate_team_score = 0
			$"/root/MultiplayerGlobals".digger_team_score = 0
			$"/root/MultiplayerGlobals".pirate_team_score = 0
			$"/root/MultiplayerGlobals".end_game = false
			get_tree().change_scene("res://data/gamemodes/Free_Roam/free_roam_host_menu.tscn")
			
	
	
	$intermission_timer.text = str(round(intermission_timer_seconds))
	
	$fade.modulate = Color(1,1,1,alpha)
	if alpha > 0.01:
		alpha-=0.25*delta
	
	if alpha < 0.01:
		alpha = 0.00
	pass
