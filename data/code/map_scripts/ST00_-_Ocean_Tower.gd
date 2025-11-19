extends Spatial
var dialogue_instance
var scene1 = preload("res://data/Assets/models/maps/MML1/Ocean Tower/story/ocean_tower_1.tscn")
var scene2 = preload("res://data/Assets/models/maps/MML1/Ocean Tower/story/ocean_tower_2.tscn")
var scene3 = preload("res://data/Assets/models/maps/MML1/Ocean Tower/story/ocean_tower_3.tscn")
var scene4 = preload("res://data/Assets/models/maps/MML1/Ocean Tower/story/ocean_tower_4.tscn")
var dialogue = scene1
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass


func _on_wait_a_second_body_entered(body):
	
	if $"/root/MultiplayerGlobals".wait == 0:
		dialogue_instance = dialogue.instance()
		add_child(dialogue_instance)
		$"/root/MultiplayerGlobals".wait = 1
		dialogue = scene2
	pass # Replace with function body.





func _on_turn_there_body_entered(body):
	if $"/root/MultiplayerGlobals".wait == 0:
		dialogue_instance = dialogue.instance()
		add_child(dialogue_instance)
		$"/root/MultiplayerGlobals".wait = 2
		dialogue = scene3


func _on_door_nearby_body_entered(body):
	if $"/root/MultiplayerGlobals".wait == 0:
		dialogue = scene3
		dialogue_instance = dialogue.instance()
		add_child(dialogue_instance)
		$"/root/MultiplayerGlobals".wait = 2
		dialogue = scene4
	pass # Replace with function body.


func _on_see_a_door_body_entered(body):
	if $"/root/MultiplayerGlobals".wait == 0 or $"/root/MultiplayerGlobals".wait == 2:
		dialogue_instance = dialogue.instance()
		add_child(dialogue_instance)
		$"/root/MultiplayerGlobals".wait = 1
		$"/root/MultiplayerGlobals".force_wait = true
	pass # Replace with function body.
