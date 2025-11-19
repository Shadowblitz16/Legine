extends Spatial


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	for _i in self.get_children ():
		var texture0 = _i.mesh.surface_get_material(0).get_texture(0)
		texture0.set_flags(0)
		
	for _r in self.get_children ():
		if not _r.mesh.surface_get_material(1) == null:
			var texture1 = _r.mesh.surface_get_material(1).get_texture(0)
			if not texture1 == null:
				texture1.set_flags(0)
				
	for _a in self.get_children ():
		if not _a.mesh.surface_get_material(2) == null:
			var texture2 = _a.mesh.surface_get_material(1).get_texture(0)
			if not texture2 == null:
				texture2.set_flags(0)
				

		


#		print("Generation Complete, all "+self.name+" meshes should now have static colliders")
