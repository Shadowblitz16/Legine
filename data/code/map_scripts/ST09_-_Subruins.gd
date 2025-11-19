extends Spatial


# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass


func _on_load_map_body_entered(body):
	if body is Player:
		$ST09R01.set_visible(true)
		$ST09R00.set_visible(false)
		$block_b/ST09R06.set_visible(false)
	pass # Replace with function body.


func _on_load_map2_body_entered(body):
	if body is Player:
		$block_b/ST09R06.set_visible(false)
		$ST09R00.set_visible(true)
		$ST09R01.set_visible(false)
	pass # Replace with function body.
