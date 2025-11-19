extends ItemList
var options_selection = 0
var default_input_delay = 0.1
var input_delay = default_input_delay
var confirm_sfx = null
var move_sfx = null
var multiplayer_menu_node = null
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	multiplayer_menu_node = get_node_or_null("../multiplayer_menu")
	move_sfx = get_node_or_null("../sfx_move")
	confirm_sfx = get_node_or_null("../sfx_confirm")
	options_selection = 0
	$music_vol.text =str(100-$"/root/MultiplayerGlobals".music_volume)
	$sfx_vol.text = str(100-$"/root/MultiplayerGlobals".sfx_volume)
	$voice_vol.text = str(100-$"/root/MultiplayerGlobals".voice_volume)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if visible == true:
		if options_selection > -1 and options_selection < get_item_count()+1:
			select(options_selection)
		
		$music_vol.text =str(100+$"/root/MultiplayerGlobals".music_volume)
		$sfx_vol.text = str(100+$"/root/MultiplayerGlobals".sfx_volume)
		$voice_vol.text = str(100+$"/root/MultiplayerGlobals".voice_volume)
		$Offline_mode.text = str($"/root/MultiplayerGlobals".offline_mode)
		
		if $"/root/MultiplayerGlobals".play_character_theme_songs == false:
			$character_themes.text = "Off"
		
		if $"/root/MultiplayerGlobals".play_character_theme_songs == true:
			$character_themes.text = "On"
			
		if $"/root/MultiplayerGlobals".dramatic_music == true:
			$"Last Stand Theme".text = "On"
			
		if $"/root/MultiplayerGlobals".dramatic_music == false:
			$"Last Stand Theme".text = "Off"
	
		$Local_Players.text = str($"/root/MultiplayerGlobals".number_of_players)
	
		if Input.is_action_pressed("ui_right"):
#			move_sfx.play()
			
			input_delay-=1*delta
			
			if options_selection == 0 and input_delay < 0.01:
				$"/root/MultiplayerGlobals".music_volume+=1
				input_delay = default_input_delay
				
			if options_selection == 1 and input_delay < 0.01:
				$"/root/MultiplayerGlobals".sfx_volume+=1
				input_delay = default_input_delay
				
			if options_selection == 2 and input_delay < 0.01:
				$"/root/MultiplayerGlobals".voice_volume+=1
				input_delay = default_input_delay
			
			if options_selection == 3:
				$"/root/MultiplayerGlobals".play_character_theme_songs = true
				
			if options_selection == 4:
				$"/root/MultiplayerGlobals".dramatic_music = true
				
			if options_selection == 8 and input_delay < 0.01:
				$"/root/MultiplayerGlobals".number_of_players+=1
				input_delay = default_input_delay
				
			if options_selection == 9 and input_delay < 0.01:
				$"/root/MultiplayerGlobals".offline_mode = true
				
			pass
			
		if Input.is_action_just_pressed("ui_left") or Input.is_action_just_pressed("ui_right"):
			move_sfx.play()
			
		if Input.is_action_pressed("ui_left"):
#			move_sfx.play()
			
			input_delay-=1*delta
			if options_selection == 0 and input_delay < 0.01:
				$"/root/MultiplayerGlobals".music_volume-=1
				input_delay = default_input_delay
				
			if options_selection == 1 and input_delay < 0.01:
				$"/root/MultiplayerGlobals".sfx_volume-=1
				input_delay = default_input_delay
				
			if options_selection == 2 and input_delay < 0.01:
				$"/root/MultiplayerGlobals".voice_volume-=1
				input_delay = default_input_delay
			
			if options_selection == 3:
				$"/root/MultiplayerGlobals".play_character_theme_songs = false
				
			if options_selection == 4:
				$"/root/MultiplayerGlobals".dramatic_music = false
				
				
			if options_selection == 8 and input_delay < 0.01:
				$"/root/MultiplayerGlobals".number_of_players-=1
				input_delay = default_input_delay
				
			if options_selection == 9 and input_delay < 0.01:
				$"/root/MultiplayerGlobals".offline_mode = false
			
			
		if Input.is_action_just_pressed("ui_up"):
			move_sfx.play()
			options_selection-=1
			pass
			
			
		if Input.is_action_just_pressed("ui_down"):
			move_sfx.play()
			options_selection+=1
			pass
		
		if Input.is_action_just_pressed("ui_accept"):
			if options_selection == 10:
				confirm_sfx.play()
				multiplayer_menu_node.options_menu = false
				multiplayer_menu_node.select(0)
				multiplayer_menu_node.menu_selection = 0
				multiplayer_menu_node.set_visible(true)
				set_visible(false)
				options_selection = 0
				pass
	
	
