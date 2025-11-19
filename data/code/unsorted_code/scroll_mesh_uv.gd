extends MeshInstance
var material = null
export var x_speed = 0.32
export var y_speed = 0
export var z_speed = 0.05

var x_value = 0.00
var y_value = 0.00
var z_value = 0.00

var timer = 0.5
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	material = get_surface_material(0)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if timer > 0.01:
		timer-=1*delta
	
	if timer < 0.01:
		timer = 0.5
	
	if x_speed > 0:
		x_value -=x_speed*delta
		
	if y_speed > 0:
		y_value -=y_speed*delta
		
	if z_speed > 0:
		z_value +=z_speed*delta
	
	if x_value > 0.256:
		x_value = 0.00
		
	if x_value < -0.256:
		x_value = 0.00
	
	if not material == null:
		material.set_uv1_offset(Vector3(x_value,y_value,z_value))
	
	if material == null and timer < 0.02:
		print("Warning! "+str(self)+" "+self.name+" 's material is null this entity may be causing script lag.")
