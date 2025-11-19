extends MeshInstance
var current_position = Vector3()
var default_position = Vector3()
var default_break_timer = 0.5
var break_timer = default_break_timer
var collapse = false
export var standing_on = false
var current_material = null
export var albedo1 = preload("res://data/Assets/CRL_GF1.png")
export var albedo2 = preload("res://data/Assets/CR_GF2.png")
var respawn = false
export var debug = false
export var MML2_Version = true
var code_is_active = false
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	current_material = get_active_material(0)
	current_position = get_global_transform().origin
	default_position = current_position
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
	if code_is_active == true:
		if collapse == false and debug == true:
			print(break_timer)
			print(current_material.albedo_texture)
		
		if break_timer > 0.01 and standing_on == true:
			break_timer-=1*delta
			
		if break_timer < 0.01 and standing_on == true:
			respawn = true
			collapse = true
			
		if collapse == false and standing_on == false and break_timer < default_break_timer:
			break_timer +=1*delta
			
		if break_timer < default_break_timer*0.50:
			current_material.albedo_texture = albedo2
		
		if break_timer > default_break_timer*0.50:
			current_material.albedo_texture = albedo1
			pass
			
			
		if collapse == true:
			global_transform.origin = Vector3(0,-9999,0)
			print(current_position)
			break_timer = default_break_timer
			standing_on = false
			collapse = false
			
		if break_timer >= 2.90 and respawn == true:
			global_transform.origin = default_position
			print("returning to spawn")
			respawn = false
			code_is_active = false

func _on_check_mob_body_entered(body):
	if body is Player:
		print("Player has landed.")
		standing_on = true
		code_is_active = true
		debug = true
	pass # Replace with function body.


func _on_check_mob_body_exited(body):
	if body is Player:
		print("Player has left.")
		if MML2_Version == true:
			standing_on = false
		debug = false
	pass # Replace with function body.
