extends Area
export var map_to = 3
export var room_to = 0
export var map_from = 3
var wait = 1
var use_door
var player
var destination = Vector3(0,0,0)
var player_number = 0
var adjust_y = -7
export var current_area = "City Hall"
var music_node = null
var music_timer = 0.25
export var music_slot := 0
#Whether to play or restart current song when using a door.

#Whether to play the music slot number.
export var change_music = false

#Use this to stop the music before loading the next area, example going from Downtown to Uptown.
export var stop_music = false
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	$MeshInstance.set_visible(false)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if music_node == null:
			if not $"/root/MultiplayerGlobals".music_node == null:
				music_node = $"/root/MultiplayerGlobals".music_node
				
	
	
	
	
	
	if $"/root/MultiplayerGlobals".player_number > 1 or not $"/root/MultiplayerGlobals".gamemode == "Free Roam":
		adjust_y = 0
	
	if $"/root/MultiplayerGlobals".player_number < 2 and $"/root/MultiplayerGlobals".gamemode == "Free Roam":
		adjust_y = 0
	
	if wait == 0 and player_number == player.my_player_number:
		if player.map_change == 1 and player.use_door == true and $"/root/MultiplayerGlobals".free_roam == true:
			if $"/root/MultiplayerGlobals".music_player == false:
				pass
#				if change_music == true and stop_music == true:
#					music_node.stop_music()
#
#				if stop_music == true:
#					music_node.stop_music()
			
			if map_to == 4 and map_from == 3:
				player.set_translation(get_node("../../ST04/04_to_03").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))
#				player.birds_sfx = false
#				music_node.stop_music = false

			if map_to == 3 and map_from == 4:
				player.set_translation(get_node("../../ST03/03_to_04").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))
#				player.birds_sfx = true
#				music_node.stop_music = true

			if map_to == 5 and map_from == 4:
				player.set_translation(get_node("../../ST05/05_to_04").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))

			if map_to == 19 and map_from == 5:
				player.set_translation(get_node("../../ST19/19_to_05").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))
			
			if map_to == 5 and map_from == 19:
				player.set_translation(get_node("../../ST05/05_to_19").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))

			if map_to == 4 and map_from == 5:
				player.set_translation(get_node("../../ST04/04_to_05").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))

			if map_to == 8 and map_from == 5:
				player.set_translation(get_node("../../ST08/08_to_05").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))

			if map_to == 5 and map_from == 8:
				player.set_translation(get_node("../../ST05/05_to_08").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))
				
			if map_to == 6 and map_from == 5:
				player.set_translation(get_node("../../ST06/06_to_05").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))
				
			if map_to == 5 and map_from == 6:
				player.set_translation(get_node("../../ST05/05_to_06").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))
				
			if map_to == 12 and map_from == 19:
				player.set_translation(get_node("../../ST12/12_to_19").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))
#				player.birds_sfx = true
				
			if map_to == 19 and map_from == 12:
				player.set_translation(get_node("../../ST19/19_to_12").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))
				
			if map_to == 302 and map_from == 3:
				player.set_translation(get_node("../../ST0C/0C_to_03").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))
#				player.birds_sfx = true
				
			if map_to == 3 and map_from == 302:
				player.set_translation(get_node("../../ST03/03_to_0C").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))
#				player.birds_sfx = true
				
			if map_to == 6 and map_from == 10:
				player.set_translation(get_node("../../ST06/06_to_10").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))
				
			if map_to == 10 and map_from == 6:
				player.set_translation(get_node("../../ST10/10_to_06").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))
#				player.birds_sfx = true


			if map_to == 11 and map_from == 10:
				player.set_translation(get_node("../../ST11/11_to_10").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))
#				player.birds_sfx = true
	

			if map_to == 10 and map_from == 11:
				player.set_translation(get_node("../../ST10/10_to_11").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))
				

			if map_to == 104 and map_from == 11:
				player.set_translation(get_node("../../ST0A/0A_to_11").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))


			if map_to == 11 and map_from == 104:
				player.set_translation(get_node("../../ST11/11_to_0A").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))

			if map_to == 303 and map_from == 302:
				player.set_translation(get_node("../../ST0E/0E_to_OC").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))
#				$"/root/MultiplayerGlobals".music_node.stop_music()
#				$"/root/MultiplayerGlobals".music_node.music_to_play = 5
				
				
				
			if map_to == 302 and map_from == 303:
				player.set_translation(get_node("../../ST0C/0C_to_0E").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))
				
			if map_to == 3 and map_from == 9:
				player.set_translation(get_node("../../ST03/03_to_09").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))
				player.inside_ruin = false
				
				
			if map_to == 9 and map_from == 3:
				player.set_translation(get_node("../../ST09/09_to_03").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))
				player.inside_ruin = true
#				player.birds_sfx = false
				
			if map_to == 9 and map_from == 11:
				player.set_translation(get_node("../../ST09/09_to_11").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))
				player.inside_ruin = true
#				player.birds_sfx = false
				
			if map_to == 11 and map_from == 9:
				player.set_translation(get_node("../../ST11/11_to_09").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))
				player.inside_ruin = false
				
				
			if map_to == 3 and map_from == 9 and room_to == 1:
				player.set_translation(get_node("../../ST03/03_to_09_02").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))
				player.inside_ruin = false
				
			if map_to == 9 and map_from == 3 and room_to == 1:
				player.set_translation(get_node("../../ST09/09_to_03_02").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))
				player.inside_ruin = true
#				player.birds_sfx = false
				
				
			if map_to == 9 and map_from == 303:
				player.set_translation(get_node("../../ST09/09_to_0E").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))
				player.inside_ruin = true
#				player.birds_sfx = false
				
			if map_to == 303 and map_from == 9:
				player.set_translation(get_node("../../ST0E/0E_to_O9").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))
				player.inside_ruin = true
#				player.birds_sfx = false


			if map_to == 12 and map_from == 110 and room_to == 0:
				player.set_translation(get_node("../../ST21/12_to_110").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))
				player.inside_ruin = false
				
			
			if map_to == 110 and map_from == 12 and room_to == 0:
				player.set_translation(get_node("../../ST1A/ST1A_to_ST12").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))
				player.inside_ruin = true
#				player.birds_sfx = false
				
				
			if map_to == 110 and map_from == 9 and room_to == 0:
				player.set_translation(get_node("../../ST1A/ST1A_to_ST09").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))
				player.inside_ruin = true
#				player.birds_sfx = false

			if map_to == 9 and map_from == 110 and room_to == 0:
				player.set_translation(get_node("../../ST09/ST09_to_ST1A").get_global_transform().origin)
				player.translate(Vector3(0,adjust_y,0))
				player.inside_ruin = true
#				player.birds_sfx = false
				
				


	pass




func _on_AM_to_cardon_body_entered(body):
	if body is Player:
		player = body
		player.current_area = current_area
		player_number = player.my_player_number
		player.map_change = 1
		wait = 0
		print("Hi "+body.character+"!")
		print(str(player.map_change))
		if $"/root/MultiplayerGlobals".music_player == false and $"/root/MultiplayerGlobals".liberation == false:
			if player.current_area == current_area and player_number == player.my_player_number and change_music == true:
#				music_node.music_to_play = music_slot
#				music_node.music_check_timer = 2
#				music_node.play_music()
				pass
	pass # Replace with function body.


func _on_AM_to_cardon_body_exited(body):
	if body is Player:
		player.use_door = false
		player = body
		wait = 1
		player.map_change = 0
		print("Cya later "+body.character+"!")
		print(str(player.map_change))
	pass # Replace with function body.

func check_player(yes):
	pass



