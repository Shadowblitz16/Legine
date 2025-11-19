extends MeshInstance
var entity
var shadow_location = Vector3()
var entity_location = Vector3()
var previous_y = 0
var model = get_parent()
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	model = get_parent()
	entity = get_parent()
	set_as_toplevel(true)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta):
#	print("parent is on floor : "+str(entity.is_on_floor()))
		
	
	if not model == null:
		if not entity.is_on_floor():
			set_translation(Vector3(entity_location.x,previous_y,entity_location.z))
			set_visible(false)
		
		if entity.is_on_floor():
			entity_location = entity.get_global_transform().origin
			set_rotation_degrees(model._model.get_rotation_degrees())
			
			set_visible(true)
			previous_y = entity_location.y
			set_translation(Vector3(entity_location.x,entity_location.y+0.025,entity_location.z))
	
	pass
