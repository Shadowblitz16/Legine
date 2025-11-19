extends MeshInstance
class_name destructible
export var hp = 128
export var building_number = 0
export var timer = 2
export var capture_node = false #Whether this object will generate a capture node for Liberation gamemodes
export var capture_node_scale = Vector3(1,1,1)
#0 Common building
#1 Library
var team = 99
export var explode_size = 10
export var explosion_speed = 25
export var explosion_adjust = Vector3(0,0.1,0)
var destroyed = preload("res://data/code/Base_Gameplay/Base_Entities/small_explosion.tscn")
#var capture_node_file = preload("res://GamePacks/MML1/MP/Gamemodes/capture_node.tscn")
var library_wreck = null
var city_hall_wreck = null
var bank_wreck = null
var police_station_wreck = null
var is_armored = false

var library_repaired
var city_hall_repaired
var bank_repaired
var police_repaired
var isdestructible = 1
var chain_reaction_bonus = false
var zone := self.name
var parent = null
var start_hp

export var attack_strength = 5
var collider = null
var static_mesh = null
# Declare member variables here. Examples:
# var a = 2
# var b = "text"
# Called when the node enters the scene tree for the first time.
func _ready():
	static_mesh = get_node_or_null('StaticBody')
#	if not static_mesh == null:
#		print("This node's static mesh is "+str(static_mesh.name)+" "+str(static_mesh))
	
	start_hp = hp
	if not get_parent() == null:
		parent = get_parent()
		if parent.name == "RootNode":
			parent = get_parent().get_parent()
			
	if not parent == null:
		if parent.get("zone"):
			zone = parent.zone
		
		if start_hp > 127:
			print(parent.zone+": "+self.name+" is destructible")
			pass
	
	if capture_node == true and $"/root/MultiplayerGlobals".liberation == true:
#		var capture_instance = capture_node_file.instance()
#		capture_instance.set_capture_scale(capture_node_scale,self.get_global_transform())
#		get_tree().get_root().add_child(capture_instance)
		pass
		if not parent == null:
			
#			print("Capture Node spawned on "+parent.name+str(" At position : ")+str(get_global_transform().origin))
			pass
	
	
	isdestructible = 1
	add_to_group("explosive",true)
#	print("Is destructible : "+str(isdestructible))
#	print(str(self)+": Parent is : "+get_parent().name)
	
	library_repaired = $"/root/MultiplayerGlobals".library_repaired
	police_repaired = $"/root/MultiplayerGlobals".police_repaired
	city_hall_repaired = $"/root/MultiplayerGlobals".city_hall_repaired
	bank_repaired = $"/root/MultiplayerGlobals".bank_repaired
	
	if hp < 100:
		$StaticBody.set_collision_layer_bit(0,false)
		$StaticBody.set_collision_mask_bit(0,false)
		$StaticBody.set_collision_mask_bit(30,true)
		$StaticBody.set_collision_layer_bit(30,true)
		

	
		
		
	
	if police_repaired == false:
		police_repaired = get_parent().get_node("a_policestation_01")
		police_repaired.set_visible(true)
		police_repaired.set_process(true)
		queue_free()
	
	if city_hall_repaired == false:
		city_hall_wreck = get_parent().get_node("a_cityhall_01")
		city_hall_wreck .set_visible(true)
		city_hall_wreck .set_process(true)
		queue_free()
		
	if bank_repaired == false:
		bank_repaired = get_parent().get_node("a_bank_01")
		bank_repaired.set_visible(true)
		bank_repaired.set_process(true)
		queue_free()
		
	if library_repaired == false:
		library_wreck = get_parent().get_node("a_library_01")
		library_wreck.set_visible(true)
		library_wreck.set_process(true)
		library_repaired = false
		queue_free()
	
	
#	explode()
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.










func explode():
	var b = destroyed.instance()
	b.start(self.get_global_transform())
	b.team = team
	b.damage_area = false
	b.def_xscale = explode_size
	b.def_yscale = explode_size
	b.def_zscale = explode_size
	b.x_speed = explosion_speed
	b.y_speed = explosion_speed
	b.z_speed = explosion_speed
	b.translate(explosion_adjust)
	b.timer = timer
	get_tree().get_root().add_child(b)
	
	if building_number == 1:
		library_wreck = get_parent().get_node("a_library_00")
		library_wreck.set_visible(true)
		library_wreck.set_process(true)
		library_repaired = false
	
	if building_number == 2:
		city_hall_wreck = get_parent().get_node("a_cityhall_00")
		city_hall_wreck .set_visible(true)
		city_hall_wreck .set_process(true)
		city_hall_repaired = false
	
	if building_number == 3:
		police_station_wreck = get_parent().get_node("a_policestation_00")
		print("Police Station Wreckage Node is : "+str(police_station_wreck))
		police_station_wreck.set_visible(true)
		police_station_wreck.set_process(true)
		police_repaired = false
	
	if building_number == 4:
		bank_wreck = get_parent().get_node("a_bank_00")
		bank_wreck.set_visible(true)
		bank_wreck.set_process(true)
		bank_repaired = false
	
	if start_hp > 127 and zone == $"/root/MultiplayerGlobals".liberation_zone and $"/root/MultiplayerGlobals".liberation == true:
		$"/root/MultiplayerGlobals".pirate_team_hp-=5
		$"/root/MultiplayerGlobals".digger_team_hp-=5
	
	queue_free()

func check_damage(oncoming_damage,delta):
	print(str(hp)+" hp left")
	hp-=oncoming_damage
	print(str(oncoming_damage)+" damage taken")
	
	if hp < 1:
		explode()
		
func chain_reaction():
	pass
