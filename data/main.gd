extends Spatial
var fade_out = false
var fade_in = false
var fade_alpha = 0.99
var blue = 1.00
var red = 1.00
var green = 1.00
var activate_intro_node = 0
var intro_finished = -1
var intro_node = null
var start_menu_node = null
var game_handler_node = null
var cutscene = null
var intro_instance = preload("res://data/STAGE/ST00/intro.tscn")
var skipping_scene = false
var done = false
var map_to_load = null
var map_loading = 0
var map_loaded = false
var player_node = preload("res://data/code/Base_Gameplay/Base_Player/Player.tscn")
var player_instance = null
var map_instance = null
var player = null
var no_scene_timer = 3
var intro_timer = 11
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	$"/root/MultiplayerGlobals".main_node = self
	$main_menu.set_process(false)
	$main_menu.set_visible(false)
	fade_alpha = 0.99
	$fade_in_out.modulate = Color(red,green,blue,1)
	if intro_node == null:
		pass
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if intro_timer > 0.00:
		intro_timer -=1*delta
	
	if intro_timer < 0.01:
		$main_menu.set_process(false)
		$main_menu.set_visible(false)
		fade_alpha = 0.99
		$fade_in_out.modulate = Color(red,green,blue,1)
		if intro_node == null:
			var intro_node_inst = intro_instance.instance()
			intro_node_inst.start = true
			fade_alpha = 0.99
			activate_intro_node = 0
			intro_finished = -1
			fade_out = false
			fade_in = true
			done = false
			skipping_scene = false
			add_child(intro_node_inst)
			intro_node = intro_node_inst 
			print(intro_node)
		intro_timer = 140
	
	$"/root/MultiplayerGlobals".show_music = false
	
	if intro_node == null:
		no_scene_timer-=1*delta
		if no_scene_timer < 0.01 and no_scene_timer > -1:
			fade_in = true
			$main_menu.set_process(true)
			$main_menu.set_visible(true)
			no_scene_timer = -99999
		pass
	
	
	if map_loading == 0:
		if not map_to_load == null and fade_alpha > 0.95:
			map_loading = 1
		
	
	if map_loading == 1:
		if not map_to_load == null:
			map_instance = map_to_load.instance()
			add_child(map_instance)
			player_instance = player_node.instance()
			map_loading = 2
			spawn_player()
			
			
	
	
	
	if Input.is_action_just_pressed("ui_accept") and skipping_scene == false and not intro_node == null:
		if done == false:
			fade_in = false
			fade_out = false
	#		intro_finished = 1
			skipping_scene = true
			fade_alpha = 1.00
			print(intro_node)
			pass
	
	if skipping_scene == true:
#		$fade_in_out.modulate = Color(red,green,blue,fade_alpha)
#		print("Fade Alpha is lying to you :"+str(fade_alpha))
		skip_scene(delta)
	
	
	if Input.is_action_just_pressed("No_Input") and map_loading == 0:
		intro_timer = 130
		$main_menu.set_process(false)
		$main_menu.set_visible(false)
		fade_alpha = 0.99
		$fade_in_out.modulate = Color(red,green,blue,1)
		if intro_node == null:
			var intro_node_inst = intro_instance.instance()
			intro_node_inst.start = true
			fade_alpha = 0.99
			activate_intro_node = 0
			intro_finished = -1
			fade_out = false
			fade_in = true
			done = false
			skipping_scene = false
			add_child(intro_node_inst)
			intro_node = intro_node_inst 
			print(intro_node)
			
	
	if fade_in == true:
		$fade_in_out.modulate = Color(red,green,blue,fade_alpha)
		if fade_alpha > 0.00:
			fade_alpha-=0.5*delta
			if fade_alpha > 0.85 and activate_intro_node == 0:
				activate_intro_node = 1
			
			if fade_alpha < 0.01:
				fade_alpha = 0.00
	
	if fade_out == true:
		$fade_in_out.modulate = Color(red,green,blue,fade_alpha)
		if fade_alpha < 1.00:
			fade_alpha+=0.5*delta
			
		if fade_alpha < 0.01:
			fade_alpha = 0.00
		
	if intro_finished == 1:
		activate_intro_node = -1
		fade_in = false
		fade_out = true
		intro_finished = -99
	
	
	
	
func skip_scene(delta):
	if fade_alpha > 0.00:
#		print(fade_alpha)
		$fade_in_out.modulate = Color(red,green,blue,fade_alpha)
		fade_alpha-=0.5*delta
		
		if fade_alpha < 0.95:
			if not intro_node == null:
				$main_menu.set_process(true)
				$main_menu.set_visible(true)
				intro_node.queue_free()
				intro_node = null
			
			if not cutscene == null:
				cutscene.queue_free()
				cutscene = null
			
			done = true
		
		if fade_alpha < 0.01:
			skipping_scene = false
			
			
	pass
	


func spawn_player():
#	if not player_instance == null:
#		player_instance.inside_ruin = false
#		player = add_child(player_instance)
#		fade_in = true
#		fade_out = false
#		$main_menu.set_visible(false)
#		$main_menu.set_process(false)
#		map_loading = 3
	pass
