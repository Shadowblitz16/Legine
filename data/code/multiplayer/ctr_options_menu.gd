extends Control
var selection = 0
var gui_timer = 0.2
var move_sfx = null
var accept_sfx = null
var parent = null
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	parent = get_node("../")
	print(str(parent))
	$ctr_options_list.add_item("Time Limit",null,true)
	$ctr_options_list.add_item("Score Limit",null,true)
	$ctr_options_list.add_item("Use Time Limit",null,true)
	$ctr_options_list.add_item("Use Score Limit",null,true)
	$ctr_options_list.add_item("Splitscreen Players",null,true)
	$ctr_options_list.add_item("Intermission Timer",null,true)
	$ctr_options_list.add_item("Back",null,true)
	$info.text = "Time Until match ends"
	$ctr_options_list.select(0)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	
	if is_visible() == true:
		if gui_timer > 0.00:
			gui_timer-=1*delta
		
		if gui_timer < 0.001:
			$use_score_label.text = str($"/root/MultiplayerGlobals".use_score_limit)
			$use_time_label.text = str($"/root/MultiplayerGlobals".use_time_limit)
			$Time_Label.text = str($"/root/MultiplayerGlobals".time_limit)
			$Score_Label.text = str($"/root/MultiplayerGlobals".score_limit)
			$ctr_options_list.select(selection)
			$split_players_label.text = str($"/root/MultiplayerGlobals".number_of_players)
			$intermission_label.text = str($"/root/MultiplayerGlobals".intermission_timer)
			gui_timer = 0.05
		
		if Input.is_action_just_pressed("ui_left"):
			if selection == 0:
				$"/root/MultiplayerGlobals".default_time_limit-=1
				$"/root/MultiplayerGlobals".time_limit = $"/root/MultiplayerGlobals".default_time_limit
			
			if selection == 1:
				$"/root/MultiplayerGlobals".default_score_limit-=1
				$"/root/MultiplayerGlobals".score_limit = $"/root/MultiplayerGlobals".default_score_limit
				
			if selection == 2:
				if $"/root/MultiplayerGlobals".use_time_limit == true:
					$"/root/MultiplayerGlobals".use_time_limit = false
					
			if selection == 3:
				if $"/root/MultiplayerGlobals".use_score_limit == true:
					$"/root/MultiplayerGlobals".use_score_limit = false
					
			if selection == 4:
				$"/root/MultiplayerGlobals".number_of_players-=1
				move_sfx.play()
				
			if selection == 5:
				$"/root/MultiplayerGlobals".intermission_timer-=1
				move_sfx.play()
				
			
			pass
			
		if Input.is_action_just_pressed("ui_right"):
			if selection == 0:
				$"/root/MultiplayerGlobals".default_time_limit+=1
				$"/root/MultiplayerGlobals".time_limit = $"/root/MultiplayerGlobals".default_time_limit
				move_sfx.play()
				
			if selection == 1:
				$"/root/MultiplayerGlobals".default_score_limit+=1
				$"/root/MultiplayerGlobals".score_limit = $"/root/MultiplayerGlobals".default_score_limit
				move_sfx.play()
				
			if selection == 2:
				if $"/root/MultiplayerGlobals".use_time_limit == false:
					$"/root/MultiplayerGlobals".use_time_limit = true
					move_sfx.play()
				
			if selection == 3:
				if $"/root/MultiplayerGlobals".use_score_limit == false:
					$"/root/MultiplayerGlobals".use_score_limit = true
					move_sfx.play()
					
			if selection == 4:
				$"/root/MultiplayerGlobals".number_of_players+=1
				move_sfx.play()
				
			if selection == 5:
				$"/root/MultiplayerGlobals".intermission_timer+=1
				move_sfx.play()
			
			
			pass
		
		if selection == 0:
			$info.text = "Info : \n Time Until match ends"
		
		if selection == 1:
			$info.text = "Info : \n Points need to win if point limit \n is on."
			
		if selection == 2:
			$info.text = "Info : \n Whether to end the match when the time \n runs out or not."
			
		if selection == 3:
			$info.text = "Info : \n Whether to end the match when the max \n score is reached or not."
			
		if selection == 4:
			$info.text = "Info : \n Adjust number of splitscreen players."
			
		
		if Input.is_action_just_pressed("ui_up"):
			if selection > 0:
				selection-=1
				$ctr_options_list.select(selection)
				if not move_sfx == null:
					move_sfx.play()
			
		if Input.is_action_just_pressed("ui_down"):
			if selection < 6:
				selection+=1
				$ctr_options_list.select(selection)
				if not move_sfx == null:
					move_sfx.play()
				
		if Input.is_action_just_pressed("ui_accept"):
			if selection == 6:
				accept_sfx.play()
				set_visible(false)
		pass
