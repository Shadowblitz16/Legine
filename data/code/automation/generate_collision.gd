tool
extends Spatial
var meshes = []
var meshes_test
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	for _i in self.get_children ():
		_i.create_trimesh_collision()
		print("Generation Complete, all "+self.name+" meshes should now have static colliders")
