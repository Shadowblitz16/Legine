extends MeshInstance
var material
var weight = 0.9
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	material = self.get_surface_material(0)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass

func _physics_process(delta):
	rotate_y($"/root/MultiplayerGlobals".sky_rotation_speed*delta)
	material.set_shader_param("dusk_weight",$"/root/MultiplayerGlobals".time_of_day_texture_weight)
	material.set_shader_param("dusk_alpha",$"/root/MultiplayerGlobals".time_of_day_alpha)
