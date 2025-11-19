extends Area
var delta2 = 0

# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	$CollisionShape/death_mesh.set_visible(false)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	delta2 = delta
	pass


func _on_death_barrier_body_entered(body):
	print(str(body.name)+" has fallen into the void.")
	if body is Base_Mob and not body is Player:
		if "hp" in body:
			body.hp = -99999
		pass
	
	if body is Player:
		body.bars = 0
		body.hp = -99999
		body.state = "KO"
		body.KO = 1
		body.has_refractor = false
		body.held_refractors = 0
		body.grab_refractor = false
		body.use_door = false
		pass
	pass # Replace with function body.


func _on_death_barrier_body_exited(body):
	pass # Replace with function body.
