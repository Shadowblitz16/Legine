extends Spatial
var maxhp = 128
var hp = 128
var animtree = null
var state_machine = null
var animplayer = null
var anim_pos = 0.00
var anim_array = []
var anim_data = []
var gui_data = null
var animation_data = null
var theme_node = preload("res://data/system/character_theme_song.tscn")
var sfx_node = preload("res://data/system/sfx_node.tscn")
var theme_instance = null
var music_player = null
var character_theme_song = []
var sfx_array = [] #0 = Hit, 1 = jump, 2 = land, 3 = ground_hit 4 = Knockdown
#You don't have to use an array you can make each sound or song its own variable if you want
#I just like arrays.

#variables to store parent sfx_players
var land_sfx = null
var hit_sfx = null
var ground_hit_sfx = null
var jump_sfx = null
var knockback_sfx = null
var shoot_sfx = null
var alert_sfx = null
var grab_zenny_sfx = null
var model_reference = self
export var character = "MML2RollMR"
var animation_update_timer = 0.25
var current_animation = "null"
#var audio_type := ".ogg"

#Choose a Player model
#Make sure to set this node's parent variable to the player node
#You can use get_node(), get_parent() or get_node_or_null() or even use a custom path as long as
#the parent is correctly assigned.
onready var parent = get_parent().get_parent()

#AnimPlayer notes for this specific model.

#if animtree.get("parameters/conditions/running") == false: check a parameter this way
#animtree.set("parameters/conditions/running",false) set a parameter this way

# Called when the node enters the scene tree for the first time.
func _ready():
	character = self.name
	print(character)
	randomize()
	#Load SFX from model directory if it has any.
	#0 = Hit, 1 = jump, 2 = land, 3 = ground_hit 4 = Knockdown
	sfx_array.append(preload("sfx/sfx-hurt1.wav"))
	sfx_array.append(preload("sfx/sfx-jump1.wav"))
	sfx_array.append(preload("sfx/sfx-land1.wav"))
	sfx_array.append(preload("sfx/hit_ground_sfx.wav"))
	sfx_array.append(preload("sfx/knockdown_sfx.wav"))
	sfx_array.append(preload("sfx/buster_shot_sfx.wav"))
	sfx_array.append(preload("sfx/sfx_alert.wav"))
	sfx_array.append(preload("sfx/sfx-getzenny1.wav"))
	#End SFX Setup
	
	#Load Theme songs you can add as many as you want just make sure the path is setup properly
	character_theme_song.append(preload("music/character_theme1.ogg"))
	character_theme_song.append(preload("music/character_theme2.ogg"))
	music_player = theme_node.instance()
	music_player.set_volume_db($"/root/MultiplayerGlobals".music_volume-8)
	add_child(music_player)
	
	music_player.set_stream(character_theme_song[randi() % character_theme_song.size()])
	if $"/root/MultiplayerGlobals".play_character_theme_songs == true:
		if not music_player.get_stream() == null:
			print(music_player.get_stream())
			music_player.play()
	
	animplayer = $AnimationPlayer
	animtree = $AnimationTree
	gui_data = self.get_node("animation_data")
	gui_data._set_position(Vector2(0,48))
	gui_data.set_visible(true)
	animation_data = gui_data.get_node("parameters")
	
	if not animtree == null:
		
		animtree.set_active(true)
		if not is_network_master():
			state_machine = animtree["parameters/playback"]
		
		if is_network_master():
			animtree.set("parameters/conditions/idle",true)
			state_machine = animtree["parameters/playback"]
			state_machine.start("idle")
			state_machine.travel("idle")
		
		anim_array.append(animtree.get("parameters/conditions/idle"))
		anim_array.append(animtree.get("parameters/conditions/running"))
		anim_array.append(animtree.get("parameters/conditions/hit"))
		anim_array.append(animtree.get("parameters/conditions/back_hit"))
		anim_array.append(animtree.get("parameters/conditions/head_hit"))
		anim_array.append(animtree.get("parameters/conditions/ground_hit"))
		anim_array.append(animtree.get("parameters/conditions/jumping"))
		anim_array.append(animtree.get("parameters/conditions/fw_jumping"))	
		anim_array.append(animtree.get("parameters/conditions/knockback"))
		anim_array.append(animtree.get("parameters/conditions/on_floor"))
		anim_array.append(animtree.get("parameters/conditions/start"))
		anim_array.append("\n\n"+"Player State : "+str(parent.state))
		anim_array.append("\n"+"Player State : "+str(parent.knockback_defense))
		anim_array.append("\n"+"Shooting Animation : "+"Null")
		anim_array.append("\n"+"State2 : "+str(parent.state2))
		anim_array.append("\n"+"Air Time : "+str(parent.air_time))
		
		
		anim_data.append(animtree.get("parameters/conditions/back_hit"))
		anim_data.append(animtree.get("parameters/conditions/fw_jumping"))
		anim_data.append(animtree.get("parameters/conditions/ground_hit"))
		anim_data.append(animtree.get("parameters/conditions/head_hit"))
		anim_data.append(animtree.get("parameters/conditions/hit"))
		anim_data.append(animtree.get("parameters/conditions/idle"))
		anim_data.append(animtree.get("parameters/conditions/jumping"))
		anim_data.append(animtree.get("parameters/conditions/knockback"))
		anim_data.append(animtree.get("parameters/conditions/on_floor"))
		anim_data.append(animtree.get("parameters/conditions/recover"))
		anim_data.append(animtree.get("parameters/conditions/running"))
		anim_data.append(animtree.get("parameters/conditions/shooting"))
		anim_data.append(animtree.get("parameters/conditions/start"))
		anim_data.append(animtree.get("parameters/conditions/zledge_pull"))
		
		
		parent.animation_data = anim_data
	
	#Check the console to see if the parent was detected correctly, null means it failed and you
	#should check your node layout to find the proper path. The path can be anything a modder wants
	#as long as the syntax works.
	if not parent == null:
		print(self.name+"'s parent is "+str(parent))
		print("Parent successfully linked.")
		if parent.child_node == null:
			parent.child_node = self
		
		if not parent.child_node == null:
			print("Parent node has accepted "+self.name+" as its child_node")
		
		if parent.child_node == null:
			print("parent "+self.name+" could not find the child node.")
			pass
	else:
		print("Parent is Null.")
	
	#Example of custom character stats/sfx etc below, you can set all kinds of things here, however remember
	#that if you modify armor or HP external factors may alter it, like junk shops etc, but you can code
	#ways around that as well with a little forethought once you learn the system.
	if not parent == null:
		#Set the SFX we preloaded above.
		#0 = Hit, 1 = jump, 2 = land, 3 = ground_hit 4 = Knockdown
		hit_sfx = parent.get_node_or_null("SFX/hit_sfx")
		print(hit_sfx)
		if not hit_sfx == null:
			hit_sfx.set_unit_db($"/root/MultiplayerGlobals".sfx_volume)
			hit_sfx.set_stream(sfx_array[0])
			
		knockback_sfx = parent.get_node_or_null("SFX/knockback_sfx")
		if not knockback_sfx == null:
			knockback_sfx.set_unit_db($"/root/MultiplayerGlobals".sfx_volume+6)
			knockback_sfx.set_stream(sfx_array[4])
			
		ground_hit_sfx = parent.get_node_or_null("SFX/ground_hit_sfx")
		if not ground_hit_sfx == null:
			ground_hit_sfx.set_unit_db($"/root/MultiplayerGlobals".sfx_volume+8)
			ground_hit_sfx.set_stream(sfx_array[3])
			
		jump_sfx = parent.get_node_or_null("SFX/jump_sfx")
		if not jump_sfx == null:
			jump_sfx.set_unit_db($"/root/MultiplayerGlobals".sfx_volume)
			jump_sfx.set_stream(sfx_array[1])
			
		land_sfx = parent.get_node_or_null("SFX/land_sfx")
		if not land_sfx == null:
			land_sfx.set_unit_db($"/root/MultiplayerGlobals".sfx_volume+4)
			land_sfx.set_stream(sfx_array[2])
			
		shoot_sfx = parent.get_node_or_null("SFX/shoot_sfx")
		if not shoot_sfx == null:
			shoot_sfx.set_unit_db($"/root/MultiplayerGlobals".sfx_volume+2)
			shoot_sfx.set_stream(sfx_array[5])
			
		alert_sfx = parent.get_node_or_null("SFX/alert_sfx")
		if not alert_sfx == null:
			alert_sfx.set_unit_db($"/root/MultiplayerGlobals".sfx_volume)
			alert_sfx.set_stream(sfx_array[6])
			
			
		grab_zenny_sfx = parent.get_node_or_null("SFX/grab_zenny_sfx")
		if not grab_zenny_sfx == null:
			grab_zenny_sfx.set_unit_db($"/root/MultiplayerGlobals".sfx_volume)
			grab_zenny_sfx.set_stream(sfx_array[7])
		
		#End Set Parent SFX
		
		if parent.animtree == null:
			parent.animtree = animtree
		parent.hp = maxhp
		parent.maxhp = maxhp
		parent.character = character
		#The value below allows this node to control various animation states
		#do not change it unless you know what you are doing!#
		parent.state_machine = state_machine        ##########
		######################################################
		print("This node's state machine has been registered to "+str(parent.state_machine)+" <==== If it says Null something is wrong")
	
	if $"/root/MultiplayerGlobals".offline_mode == false:
		if not parent.current_character == character:
			queue_free()
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta):
#	if parent.state == "knockback":
#		#0 = Hit, 1 = jump, 2 = land, 3 = ground_hit 4 = Knockdown
#
#		pass
	#Do your animations here or in functions called by physics process delta, the parent node has all of
	#the needed code for ganeplay you need only tie animations to it, but the gameplay mechanics
	#run on physics process delta, _process can be used for non physics related animations or code, you can also
	#grab or alter player variables using parent.variable_name func _ready has an example of this.
	
	#Execute animation function, it's best to alter animations inside the function below _physics_process(delta)
	if not parent == null and not animtree == null and not anim_data == null:
		animation()
	
	
	
	
	
	
	pass
	
func animation():
	#You don't have to script animations here, but it makes organizing things easier, you can also
	#declare your own functions similar to the above func animation() if you want something more advanced.
	anim_array[0] = "Idle : "+str(animtree.get("parameters/conditions/idle"))
	anim_array[1] = "\nRunning : "+str(animtree.get("parameters/conditions/running"))
	anim_array[2] = "\nHit : "+str(animtree.get("parameters/conditions/hit"))
	anim_array[3] = "\nBack_Hit : "+str(animtree.get("parameters/conditions/back_hit"))
	anim_array[4] = "\nHead_hit : "+str(animtree.get("parameters/conditions/head_hit"))
	anim_array[5] = "\nGround Hit : "+str(animtree.get("parameters/conditions/ground_hit"))
	anim_array[6] = "\nJumping : "+str(animtree.get("parameters/conditions/jumping"))
	anim_array[7] = "\nFW Jumping : "+str(animtree.get("parameters/conditions/fw_jumping"))
	anim_array[8] = "\nKnockback : "+str(animtree.get("parameters/conditions/knockback"))
	anim_array[9] = "\nOn Floor : "+str(animtree.get("parameters/conditions/on_floor"))
	anim_array[10] = "\nStart : "+str(animtree.get("parameters/conditions/start"))
	anim_array[11] = "\n\n"+"Player State : "+str(parent.state)
	anim_array[12] = "\n"+"Knockback Def : "+str(parent.knockback_defense)
	anim_array[13] = "\n"+"Shooting Animation : "+str(animtree.get("parameters/conditions/shooting"))
	anim_array[14] = "\n"+"State2 : "+str(parent.state2)
	anim_array[15] = "\n"+"Air Time : "+str(parent.air_time)
	animation_data.text = str(anim_array)
	
	
	anim_data[0] = animtree.get("parameters/conditions/back_hit")
	anim_data[1] = animtree.get("parameters/conditions/fw_jumping")
	anim_data[2] = animtree.get("parameters/conditions/ground_hit")
	anim_data[3] = animtree.get("parameters/conditions/head_hit")
	anim_data[4] = animtree.get("parameters/conditions/hit")
	anim_data[5] = animtree.get("parameters/conditions/idle")
	anim_data[6] = animtree.get("parameters/conditions/jumping")
	anim_data[7] = animtree.get("parameters/conditions/knockback")
	anim_data[8] = animtree.get("parameters/conditions/on_floor")
	anim_data[9] = animtree.get("parameters/conditions/recover")
	anim_data[10] = animtree.get("parameters/conditions/running")
	anim_data[11] = animtree.get("parameters/conditions/shooting")
	anim_data[12] = animtree.get("parameters/conditions/start")
	
		
		
		
	

	if not parent.is_network_master() and animtree.is_active() == true:
		if not parent == null:
			anim_data = parent.animation_data
		
		if not anim_data == null:
			animtree.set("parameters/conditions/back_hit",anim_data[0])
			animtree.set("parameters/conditions/fw_jumping",anim_data[1])
			animtree.set("parameters/conditions/ground_hit",anim_data[2])
			animtree.set("parameters/conditions/head_hit",anim_data[3])
			animtree.set("parameters/conditions/hit",anim_data[4])
			animtree.set("parameters/conditions/idle",anim_data[5])
			animtree.set("parameters/conditions/jumping",anim_data[6])
			animtree.set("parameters/conditions/knockback",anim_data[7])
			animtree.set("parameters/conditions/on_floor",anim_data[8])
			animtree.set("parameters/conditions/recover",anim_data[9])
			animtree.set("parameters/conditions/running",anim_data[10])
			animtree.set("parameters/conditions/shooting",anim_data[11])
			animtree.set("parameters/conditions/start",anim_data[12])
		pass
			

	
	
	
	if parent.state == "hit":
		if animtree.get("parameters/conditions/hit") == false:
			state_machine.start("hit")
			animtree.set("parameters/conditions/hit",true)
			
	if not parent.state == "hit" and not parent.state == "knockback":
			animtree.set("parameters/conditions/hit",false)
	
	pass
	
	if $"/root/MultiplayerGlobals".offline_mode == false:
		if not parent.current_character == character:
			queue_free()
	
	
func _process(delta):
#	if not parent.is_network_master():
#		print(str(parent.on_floor))
	#animation setter for puppet players.
	if animation_update_timer > 0.00:
		animation_update_timer-=1*delta
		pass
	
	if parent.is_network_master():
		current_animation = animtree.get("parameters/playback").get_current_node()
		parent.current_animation = current_animation
	
	
	if animation_update_timer < 0.01 and not anim_data == null:
		
		if not parent.is_network_master():
			animtree.set("parameters/conditions/idle",false)
			
			if not current_animation == parent.animation_to_use:
				current_animation = parent.animation_to_use
				state_machine.start(parent.animation_to_use)
			
			pass
#			print(current_animation)
##			print("current_anim is "+str(current_animation))
#			if anim_data[5] == true and anim_data[10] == false:
#				state_machine.start("start")
#				state_machine.travel("idle")
#
#			if anim_data[10] == true and parent.on_floor == true:
#				if not current_animation == "idle" and not current_animation == "run":
#					state_machine.start("idle")
#					state_machine.travel("run")
#
#			if anim_data[1] == true and anim_data[6] == false and anim_data[9] == false and anim_data[4] == false and anim_data[6] == false and anim_data[7] == false:
#				if parent.on_floor == false:
#					if not current_animation == "knockback" and not current_animation == "hit":
#						state_machine.start("fw_jumping")
#
#				if parent.on_floor == true and not current_animation == "run":
#					print("FW Jumping = "+str(anim_data[1]))
#					if not current_animation == "idle":
#						state_machine.travel("idle")
#
#				pass
#
#			if anim_data[6] == true and anim_data[1] == false and anim_data[9] == false and anim_data[4] == false and anim_data[7] == false:
#				if not parent.pup_anim_state == "hit" and not parent.pup_anim_state == "knockback":
#					if parent.on_floor == false:
#						state_machine.start("jumping")
#
#					if parent.on_floor == true:
#						state_machine.start("idle")
#
#				pass
#
#			if parent.pup_anim_state == "hit" and parent.on_floor == true:
#				state_machine.start("hit")
#				pass
#
#			if parent.pup_anim_state == "knockback" and parent.on_floor == false:
#				state_machine.start("knockback")
#				pass
#
#			if anim_data[0] == true:
#
#				pass
#
#			if anim_data[0] == true:
#
#				pass
#
#			if anim_data[0] == true:
#
#				pass
#
		
		
		
		
		
		
		
		animation_update_timer = 0.05
	
