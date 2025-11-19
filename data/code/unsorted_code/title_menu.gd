extends TextureRect
var cursor_position = 0

var position1 = Vector2(131,25)
var position2 = Vector2(131,65)
var position3 = Vector2(131,101)
var position4 = Vector2(131,136)
var position5 = Vector2(131,65)
var position6 = Vector2(131,65)
var position7 = Vector2(131,201)
var timer = 1
var main_menu = 1
var options_menu = 0
var multiplayer_menu = 0
var music
var music_node = load("res://MML1/music/Music.tscn")
var music_instance
var root_node
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	
	music = get_node_or_null("Music")
	music_instance = music_node.instance()
	add_child(music_instance)
	pass # Replace with function body.



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
#	print($"/root/MultiplayerGlobals".p1_character)
#	if $"/root/MultiplayerGlobals".dynamic_music == true and $"/root/MultiplayerGlobals".character_themes == true:
#		if $"/root/MultiplayerGlobals".p1_character == "Roll" and $"Music/angels_with_burning_hearts_eng_mus".playing == true:
#			$"Music/angels_with_burning_hearts_eng_mus".stop()
#
#		if $"/root/MultiplayerGlobals".p1_character == "Roll" and $"Music/roll_theme_vocals".playing == false:
#			$"Music/roll_theme_vocals".play()
	
	if options_menu == 1:
		position1 = Vector2(23,25)
		position2 = Vector2(23,65)
		position3 = Vector2(23,101)
		position4 = Vector2(23,136)
		position5 = Vector2(23,65)
		position6 = Vector2(23,65)
		position7 = Vector2(23,201)
		
		
	if main_menu == 1:
		position1 = Vector2(131,25)
		position2 = Vector2(131,65)
		position3 = Vector2(131,101)
		position4 = Vector2(131,136)
		position5 = Vector2(131,65)
		position6 = Vector2(131,65)
		position7 = Vector2(131,201)
	
	if Input.is_action_just_pressed("game_check"):
		print("Fan Content Mode = "+str($"/root/MultiplayerGlobals".fan_content_mode))
		print("Mods enabled = "+str($"/root/MultiplayerGlobals".mods_enabled))
		print("Current Game = "+$"/root/MultiplayerGlobals".current_game)
	
	if timer < 0.01 and visible == true:
		$options_menu/fan_content_mode.text = "Fan Content : "+str($"/root/MultiplayerGlobals".fan_content_mode)
		$options_menu/mods_mode.text = "Mods        : "+str($"/root/MultiplayerGlobals".mods_enabled)
		if $"/root/MultiplayerGlobals".classic == true:
			$options_menu/control_type.text = "Control Type : Classic"
		
		if $"/root/MultiplayerGlobals".classic == false:
			$options_menu/control_type.text = "Control Type : New"
			
		$options_menu/current_game.text = "Game            "+str($"/root/MultiplayerGlobals".current_game)
		
		timer = 1
		
	if timer > 0.00:
		timer -=1*delta
	
	if Input.is_action_just_pressed("ui_down") and visible == true:
		$SFX/cursor_move_sfx.play()
		if main_menu == 1 and cursor_position == 1:
			cursor_position = 6
		
		if options_menu == 1 and cursor_position == 7:
			cursor_position = -1
		
		cursor_position+=1
		print(cursor_position)
	
	if Input.is_action_just_pressed("ui_up") and visible == true:
		$SFX/cursor_move_sfx.play()
		if cursor_position == 7 and main_menu == 1:
			cursor_position = 2
		
		if options_menu == 1 and cursor_position == 7:
			cursor_position = 4
		
		cursor_position-=1
		print(cursor_position)
		
	
	if cursor_position > 7 and main_menu == 1:
		cursor_position = 0

	
	if cursor_position < 0 and main_menu == 1:
		cursor_position = 7
		
	if cursor_position < 0 and options_menu == 1:
		cursor_position = 7
	
	if cursor_position > 3 and options_menu == 1 and not cursor_position == 7:
		cursor_position = 7
		print(cursor_position)
	
	if cursor_position > 7 and options_menu == 1:
		cursor_position = 0
	
	
	if cursor_position < 0 and options_menu == 1:
		cursor_position = 3
	
	
	if Input.is_action_just_pressed("ui_accept") and visible == true:
		$SFX/menu_choose_sfx.play()
		timer = 0.25
		
		if cursor_position == 0 and main_menu == 1:
			$"/root/MultiplayerGlobals".spawn = 1
			options_menu = 0
			cursor_position = 0
			main_menu = 0
#			music_instance.in_game = 1
#			$"Music/angels_with_burning_hearts_eng_mus".play()
			set_visible(false)
			pass
		
		if cursor_position == 7 and main_menu == 1:
			main_menu = 0
			options_menu = 1
			cursor_position = 0
		
		if cursor_position == 7 and main_menu == 0:
			main_menu = 1
			options_menu = 0
			cursor_position = 0
			
			print("Main Menu = "+str(main_menu))
			print("Options Menu = "+str(options_menu))
			pass
		
	if Input.is_action_just_pressed("ui_right") and visible == true:
		timer = 0.025
		if cursor_position == 0 and $"/root/MultiplayerGlobals".classic == false:
			$"/root/MultiplayerGlobals".classic = false
			
		if cursor_position == 0 and $"/root/MultiplayerGlobals".classic == true:
			$SFX/cursor_move_sfx.play()
			$"/root/MultiplayerGlobals".classic = false
		if cursor_position == 1 and $"/root/MultiplayerGlobals".fan_content_mode == false:
			$SFX/cursor_move_sfx.play()
			$"/root/MultiplayerGlobals".fan_content_mode = true
		
		if cursor_position == 1 and $"/root/MultiplayerGlobals".fan_content_mode == true:
			$"/root/MultiplayerGlobals".fan_content_mode = true
			
		if cursor_position == 2 and $"/root/MultiplayerGlobals".mods_enabled == false:
			$SFX/cursor_move_sfx.play()
			$"/root/MultiplayerGlobals".mods_enabled = true
		
		if cursor_position == 2 and $"/root/MultiplayerGlobals".mods_enabled == true:
			$"/root/MultiplayerGlobals".mods_enabled = true
		
	
	if Input.is_action_just_pressed("ui_left") and visible == true:
		timer = 0.025
		if cursor_position == 0 and $"/root/MultiplayerGlobals".classic == false:
			$SFX/cursor_move_sfx.play()
			$"/root/MultiplayerGlobals".classic = true
		
		if cursor_position == 0 and $"/root/MultiplayerGlobals".classic == true:
			$"/root/MultiplayerGlobals".classic = true
			
		if cursor_position == 1 and $"/root/MultiplayerGlobals".fan_content_mode == false:
			$"/root/MultiplayerGlobals".fan_content_mode = false
			
		if cursor_position == 1 and $"/root/MultiplayerGlobals".fan_content_mode == true:
			$SFX/cursor_move_sfx.play()
			$"/root/MultiplayerGlobals".fan_content_mode = false
			
		if cursor_position == 2 and $"/root/MultiplayerGlobals".mods_enabled == false:
			$"/root/MultiplayerGlobals".mods_enabled = false
			
		if cursor_position == 2 and $"/root/MultiplayerGlobals".mods_enabled == true:
			$SFX/cursor_move_sfx.play()
			$"/root/MultiplayerGlobals".mods_enabled = false
		pass
		
		pass
	
	if main_menu == 0:
		$main_menu.set_visible(false)
		
	if main_menu == 1:
		$main_menu.set_visible(true)
	
	
	if options_menu == 1:
		$options_menu.set_visible(true)
		
	if options_menu == 0:
		$options_menu.set_visible(false)
	
	
	
	
	if cursor_position == 0:
		$cursor.set_position(Vector2(position1.x,position1.y))
		
	if cursor_position == 1:
		$cursor.set_position(Vector2(position1.x,position2.y))
	
	if cursor_position == 2:
		$cursor.set_position(Vector2(position1.x,position3.y))
		
	if cursor_position == 3:
		$cursor.set_position(Vector2(position1.x,position4.y))
	
	if cursor_position == 7:
		$cursor.set_position(Vector2(position1.x,position7.y))
	pass
