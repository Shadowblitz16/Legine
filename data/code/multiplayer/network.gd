extends Node
const DEFAULT_PORT = 5030
const MAX_CLIENTS = 8

var ip_address = "127.0.0.1"
var server
var client
var player = load("res://data/code/Base_Gameplay/Base_Player/Player.tscn")
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	get_tree().connect("connected_to_server",self,"_connected_to_server")
	get_tree().connect("server_disconnected",self,"_server_disconnected")
	get_tree().connect("network_peer_connected",self,"_player_connected")


	

func _connected_to_server() -> void:
	print("Connection successful!")
	yield(get_tree().create_timer(0.1),"timeout")
	pass
	
func _server_disconnected(id) -> void:
	print("Lost connection to server...")
	if Players.has_node(str(id)):
		Players.get_node(str(id)).queue_free()
	pass

func create_server() -> void:
	server = NetworkedMultiplayerENet.new()
	server.create_server(DEFAULT_PORT, MAX_CLIENTS)
	get_tree().set_network_peer(server)
	$"/root/MultiplayerGlobals".set_network_master(1)
	get_tree().network_peer.set_peer_timeout(1,30000,30000,30000)
	pass

func join_server() -> void:
	client = NetworkedMultiplayerENet.new()
	client.create_client(ip_address, DEFAULT_PORT)
	get_tree().set_network_peer(client)
	$"/root/MultiplayerGlobals".set_network_master(1)
	

func instance_player(id):
	var player_instance = MultiplayerGlobals.instance_node_at_location(player,Players, Vector3(0,0,0))
	player_instance.name = str(id)
	player_instance.set_network_master(id)
	player_instance.node_network_id = id
	player_instance.p1 = 0
	player_instance.p2 = -99
	player_instance.p3 = -99
	player_instance.p4 = -99
	player_instance.team = $"/root/MultiplayerGlobals".p1_team
#	player_instance.current_character = $"/root/MultiplayerGlobals".char_name_list[$"/root/MultiplayerGlobals".player0_character]
	print("PLAYER ID IS "+str(player_instance.node_network_id))
	pass




func _player_connected(id) -> void:
	print("Player " +str(id) + " has connected!")
	get_tree().network_peer.set_peer_timeout(id,30000,30000,30000)
	instance_player(id)


func _process(delta):
	ip_address = $"/root/MultiplayerGlobals".target_ip
	pass


