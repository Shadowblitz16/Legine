extends Spatial
export var team = 0
var tron_team_tex = preload("res://data/Assets/tron_spawn.png")
var system_team_tex = preload("res://data/Assets/reaver_eye1.png")
export var inside_ruin = false
#0 is the digger team
#1 is the pirate team
#2 is the carbon team
#3 is the system/reaverbot team

# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	if $"/root/MultiplayerGlobals".free_roam == true:
		$"/root/MultiplayerGlobals".spawn_node.append(self)
		
	if team == 0 and $"/root/MultiplayerGlobals".free_roam == false:
		$"/root/MultiplayerGlobals".digger_spawn_node.append(self)
		
	if team == 1 and $"/root/MultiplayerGlobals".free_roam == false:
		$spawn_icon.texture = tron_team_tex
		$"/root/MultiplayerGlobals".pirate_spawn_node.append(self)
		
	if team == 4 and $"/root/MultiplayerGlobals".free_roam == false:
		$spawn_icon.texture = system_team_tex
		$"/root/MultiplayerGlobals".system_spawn_node.append(self)
		
		
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass
