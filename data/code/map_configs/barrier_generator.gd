extends Spatial
export var hp = 128
export var building_number = 0
export var timer = 2
#0 Common building
#1 Library
var team = 99
export var explode_size = 10
export var explosion_speed = 25
export var explosion_adjust = Vector3(0,0.1,0)
var destroyed = preload("res://data/code/Base_Gameplay/Base_Entities/small_explosion.tscn")
export var barrier_id = 0
export var shield_id = 0
var barrier_instance = null
var parent = null
var is_armored = false
var inside_enemy = 0
var previous_damage = 0
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	parent = get_parent()
	barrier_instance = get_node_or_null("barrier")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if inside_enemy == 1:
		hp-=previous_damage*delta
		$hit_sfx.play()
	
	
	if hp < 1:
		explode()
	
#	if Input.is_action_just_pressed("jump"):
#		hp-=999
#		print(hp)
	pass
	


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
	parent.queue_free()

func check_damage(oncoming_damage):
	$"../hit_sfx".play()
	print(str(hp)+" hp left")
	hp-=oncoming_damage
	print(str(oncoming_damage)+" damage taken")
	
	if hp < 1:
		explode()


func _on_check_damage_area_entered(area):
	hp-=area.power
	$hit_sfx.play()
	if "dps" in area:
		if "power" in area:
			previous_damage = area.power
			inside_enemy = 1
	pass # Replace with function body.
