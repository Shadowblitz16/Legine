extends Spatial
var interact = false
var dads_boat = preload("res://data/Assets/native_resources/ship_girl.tres")
var node_title = "My_dads_new_boat"
var timer = 2
var nearby = false
var current_player = null
var dialogue_balloon = preload("res://addons/dialogue_manager/example_balloon/example_balloon.tscn")
# Declare member variables here. Examples:
# var a = 2
# var b = "text"

var freeze = false
# Called when the node enters the scene tree for the first time.
func _ready():
	$AnimationPlayer.play("anim_001")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if not current_player == null:
		if current_player.chat_with_npc == true and current_player.talk_wait == false:
			chat_with_npc(freeze)
			$"/root/MultiplayerGlobals".freeze_player = true
			current_player.chat_with_npc = false
			current_player.talk_wait = true
	
	if timer > 0.00:
		timer-=1*delta
	
	if timer < 0.01:
		$AnimationPlayer.play("anim_001")
		timer = 2+randi() % 2
		
		if timer == 0:
			timer = 2
	pass


func _on_npc_interaction_body_entered(body):
	if body is Player:
		print("Player is nearby...")
		nearby = true
		if body.is_network_master():
			current_player = body
			print("Player is "+str(current_player))
		


func _on_npc_interaction_body_exited(body):
	if body is Player:
		body.wait_to_chat = 1
		print("Player has left.")
		body.chat_with_npc = false
		current_player.chat_with_npc = false
		current_player.talk_wait = false
		current_player = null
		



func chat_with_npc(freeze) -> void:
	print("Loading dialogue...")
	$"/root/MultiplayerGlobals".can_pause = false
	DialogueManager.show_example_dialogue_balloon("My_dads_new_boat",dads_boat)
	$"/root/MultiplayerGlobals".freeze_timer = 9999
	
	pass





