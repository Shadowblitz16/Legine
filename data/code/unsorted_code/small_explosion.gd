extends Spatial
var velocity = Vector3()
var speed = 0
var def_yscale
var def_xscale
var def_zscale
var def_alpha = 25
var alpha = def_alpha
var size
var x_speed
var y_speed
var z_speed
var reverse = false
var end_instance = false
var damage_area
var team = 99
var attack_strength = 5
var knockback_strength = 1
var material = null
var timer = 4
var boss_explode = false
var parent = null
var power = 1
# Declare member variables here. Examples:
# var a = 2
# var b = "text"

# Called when the node enters the scene tree for the first time.
func _ready():
	scale.x = 0.005
	scale.y = 0.005
	scale.z = 0.005
	print("Explosion Location = ",transform)
	$explode_sfx.play()
	pass # Replace with function body.



func start(xform):
	set_global_transform(xform)
	scale.x = 0.005
	scale.y = 0.005
	scale.z = 0.005
	if damage_area == true:
		$damage_area.set_process(true)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	rotate_y(15*delta)
	if timer > 0.00:
		timer-=1*delta
#		print(timer)
	pass

func _physics_process(delta):
	$damage_area.attack_strength = attack_strength
#	print(attack_strength)
#	print(alpha)
	if reverse == false:
		if scale.x < def_xscale:
			scale.x+=x_speed*delta
			
			if scale.x > 0.25:
				scale.x+=x_speed*0.50*delta
		
		if scale.y < def_yscale:
			scale.y += y_speed*delta
			
			if scale.y > def_yscale*0.50:
				scale.y+=y_speed*0.50*delta
		
		if scale.z < def_zscale:
			alpha-=0.25*delta
			scale.z +=z_speed*delta
			
			if scale.z > def_zscale*0.50:
				scale.z+=z_speed*0.50*delta
			
	if reverse == true :
		if scale.x > def_xscale:
			scale.x-=x_speed*delta
			
			if scale.x > 0.25:
				scale.x-=x_speed*0.50*delta
		
		if scale.y > def_yscale:
			scale.y -= y_speed*delta
			
			if scale.y > def_yscale*0.50:
				scale.y-=y_speed*0.50*delta
		
		if scale.z > def_zscale:
			alpha-=0.25*delta
			scale.z -=z_speed*delta
			
			if scale.z > def_zscale*0.50:
				scale.z-=z_speed*0.50*delta
				
	
	if alpha < 0.10:
		alpha = 0.00
	material = $MeshInstance.get_surface_material(0)
	pass

	if scale.x >= def_xscale-0.25 and scale.y >= def_yscale-0.25 and scale.z >= def_zscale-0.25 and reverse == false:
		def_xscale = def_xscale*-1+5
		def_yscale = def_yscale*-1+5
		def_zscale = def_zscale*-1+5
		reverse = true
		
	if scale.x <= def_xscale+0.01 and scale.y <= def_yscale+0.01 and scale.z <= def_zscale+0.01 and reverse == true or timer < 0.01:
		queue_free()

func explosion_damage():
	pass


func _on_explode_sfx_finished():
#	end_instance = true
	pass # Replace with function body.


func _on_damage_area_body_entered(body):
	if body is StaticBody and boss_explode == true:
		if body.get_parent().has_method("explode"):
			body.get_parent().explode()
			print("Weee ahahahahaha")
	pass # Replace with function body.


func _on_damage_area_body_exited(body):
	if body is StaticBody and boss_explode == true:
		if body.get_parent().has_method("explode"):
			body.get_parent().explode()
			print("Weee ahahahahaha")
	pass # Replace with function body.
