extends Control
var gui_timer = 0.25
var alert = false
var watching = false
var not_implmented_yet = false
var wait = 0
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	
	$"/root/MultiplayerGlobals".gui_node = self
	if $"/root/MultiplayerGlobals".liberation == true and $team_progress.visible == false:
		$team_progress.set_visible(true)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	$pause_menu/pause_hp_bar.value = $player_health.hp
#	print($player_health.hp)
	$pause_menu/pause_hp_bar.set_self_modulate($player_health.bar_color)
	$pause_menu/pause_hp_bg.set_self_modulate($player_health.bar_bg_color)
	
	if $pause_menu.is_visible() == true:
		wait = 1
		
	if $pause_menu.is_visible() == false:
		
		wait = 0
	
	if gui_timer > 0.00:
		gui_timer -=1*delta
		
	if gui_timer < 0.01:
			
		
		if watching == false:
			$take_control.set_visible(false)
			$not_implemented.set_visible(false)
			$reaver_controls.set_visible(false)
			
		if watching == true:
			$reaver_controls.set_visible(true)
			if not_implmented_yet == false:
				$take_control.set_visible(true)
				$not_implemented.set_visible(false)
			
			if not_implmented_yet == true:
				$not_implemented.set_visible(true)
			
			if not_implmented_yet == false:
				$not_implemented.set_visible(false)
		
		
		if alert == false:
			$player_health/reaver_eye.set_visible(false)
		
		if alert == true:
			$player_health/reaver_eye.set_visible(true)
		
		$team_progress.text = "Progress: "+str($"/root/MultiplayerGlobals".liberation_progress)+"%"
		if $"/root/MultiplayerGlobals".liberation_progress > 99:
			$"/root/MultiplayerGlobals".liberation_progress = ceil(100)
			gui_timer = 0.125
	pass
