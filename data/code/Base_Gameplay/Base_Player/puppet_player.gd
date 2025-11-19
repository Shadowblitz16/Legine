extends Spatial
class_name Puppet_players
var network_id
var team = 0
var spawn_point = Vector3()
var spawn_number = 0
var spawn_timer = 2
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	update_spawns()
	set_translation(spawn_point)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	if spawn_timer > 0.00:
		spawn_timer-=1*delta
	
	if spawn_timer <= 0.01 and spawn_timer > -1:
		update_spawns()
		print("Puppet Spawn updated")
		spawn_timer = -99
	pass

func update_spawns():
	
	
	if $"/root/MultiplayerGlobals".spawn_node.empty() == true:
		spawn_point = get_global_transform().origin
			
	
	if $"/root/MultiplayerGlobals".free_roam == false:
		if team == 0:
			if not $"/root/MultiplayerGlobals".digger_spawn_node.empty() == true:
				spawn_number = randi()%$"/root/MultiplayerGlobals".digger_spawn_node.size()
				
				if spawn_number > $"/root/MultiplayerGlobals".digger_spawn_node.size():
					spawn_number = 0
				
				if not $"/root/MultiplayerGlobals".digger_spawn_node[spawn_number] == null:
					spawn_point = $"/root/MultiplayerGlobals".digger_spawn_node[spawn_number].get_global_transform().origin
				
				
				
		if team == 1:
			if not $"/root/MultiplayerGlobals".pirate_spawn_node.empty() == true:
				spawn_number = randi()%$"/root/MultiplayerGlobals".pirate_spawn_node.size()
				
				if spawn_number > $"/root/MultiplayerGlobals".pirate_spawn_node.size():
					spawn_number = 0
				
				if not $"/root/MultiplayerGlobals".pirate_spawn_node[spawn_number] == null:
					spawn_point = $"/root/MultiplayerGlobals".pirate_spawn_node[spawn_number].get_global_transform().origin
					
					
		if team == 4:
			if not $"/root/MultiplayerGlobals".system_spawn_node.empty() == true:
				spawn_number = randi()%$"/root/MultiplayerGlobals".system_spawn_node.size()
				
				if spawn_number > $"/root/MultiplayerGlobals".system_spawn_node.size():
					spawn_number = 0
				
				if not $"/root/MultiplayerGlobals".system_spawn_node[spawn_number] == null:
					spawn_point = $"/root/MultiplayerGlobals".system_spawn_node[spawn_number].get_global_transform().origin
	if $"/root/MultiplayerGlobals".free_roam == true:
		if not $"/root/MultiplayerGlobals".spawn_node.empty() == true:
			spawn_number = randi()%$"/root/MultiplayerGlobals".spawn_node.size()
			
			if spawn_number > $"/root/MultiplayerGlobals".spawn_node.size():
				spawn_number = 0
			
			if not $"/root/MultiplayerGlobals".spawn_node[spawn_number] == null:
				spawn_point = $"/root/MultiplayerGlobals".spawn_node[spawn_number].get_global_transform().origin
	
	pass
	
	





remote func recieve_position():
	print("Data has been recieved but was discarded")



