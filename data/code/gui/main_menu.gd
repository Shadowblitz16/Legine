extends Control
var vis_timer = 0.45
var is_visible = 0
var menu_active = false
var start_array = [0,1,2,3,4]
var selection = 0
var parent = null
var menu_visible = true
var wait = false
var map_to_load = null
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	parent = get_parent()
	$menu_list.add_item(" Multiplayer",null,true)
	$menu_list.add_item(" Quit Game",null,true)
	
	$multiplayer_menu.add_item(" Gamemode ",null,true)
	$multiplayer_menu.add_item(" Host",null,true)
	$multiplayer_menu.add_item(" Join",null,true)
	$multiplayer_menu.add_item(" Options",null,true)
	$multiplayer_menu.add_item(" Exit",null,true)
	
	$options_menu.add_item(" Music Volume",null,true)
	$options_menu.add_item(" SFX Volume",null,true)
	$options_menu.add_item(" Voice Volume",null,true)
	$options_menu.add_item(" Character Theme Songs",null,true)
	$options_menu.add_item(" Last Stand Music",null,true)
	$options_menu.add_item(" Digger Narrator",null,true)
	$options_menu.add_item(" Pirate Narrator",null,true)
	$options_menu.add_item(" System Narrator",null,true)
	$options_menu.add_item(" Splitscreen Players",null,true)
	$options_menu.add_item(" Offline Mode",null,true)
	
	$options_menu.add_item(" Back",null,true)
	$options_menu.select(0)
	$title_logo/press_start.set_visible(false)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	$"/root/MultiplayerGlobals".target_ip = $server_ip.text
	$"/root/MultiplayerGlobals".nickname = $nickname_box.text
	
	if parent.fade_alpha > 0.97 and menu_active == true:
		menu_visible = false
	
	if menu_visible == false:
		set_visible(false)
	
	
	if menu_visible == true and wait == false:
		set_visible(true)
		if Input.is_action_just_pressed("ui_accept"):
			if menu_active == true:
				parent.intro_timer = 900
				if selection == 0:
					$sfx_confirm.play()
					$multiplayer_menu.set_visible(true)
					$menu_list.set_visible(false)
					$multiplayer_menu.select(0)
					$game_label.set_visible(true)
#					menu_visible = false
					wait = true
			
				if selection == 1:
					$sfx_confirm.play()
					get_tree().quit()
		
		
		if Input.is_action_just_pressed("ui_accept"):
			if menu_active == false:
				parent.intro_timer = 20
				$sfx_confirm.play()
				$title_logo/press_start.set_visible(false)
				$title_logo/press_start.set_process(false)
				menu_active = true
				$menu_list.set_visible(true)
				$menu_list.select(selection)
			
			
		
		if Input.is_action_just_pressed("ui_down"):
			parent.intro_timer = 120
			if selection < start_array.size()-4:
				$sfx_move.play()
				selection+=1
				$menu_list.select(selection)
				
		if Input.is_action_just_pressed("ui_up"):
			parent.intro_timer = 120
			if selection > 0:
				$sfx_move.play()
				selection-=1
				$menu_list.select(selection)
		
		if menu_active == true:
			$title_logo/press_start.set_visible(false)
		
		if menu_active == false:
			if vis_timer > 0.00:
				vis_timer-=1*delta
			
			if vis_timer < 0.01:
				if is_visible == 1:
					$title_logo/press_start.set_visible(true)
					is_visible = 0
					vis_timer = 0.45
					return
				
				if is_visible == 0 or is_visible == 2:
					$title_logo/press_start.set_visible(false)
					is_visible = 1
					vis_timer = 0.45
					return
		
		
		
		

		pass
	pass
