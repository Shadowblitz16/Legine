extends Area
#class_name Trigger

# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if $"/root/MultiplayerGlobals".release_node == true:
		$"/root/MultiplayerGlobals".release_node = false
		print(self.name+str(" : Node Released"))
		$"/root/MultiplayerGlobals".force_wait = false
		$"/root/MultiplayerGlobals".wait = 0
		queue_free()
	pass
