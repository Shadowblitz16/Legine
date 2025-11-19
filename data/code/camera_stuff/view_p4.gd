extends Viewport
var number_of_players = 0
var parent = null
var size_update_timer = 0.15
var default_size_update_timer = 1
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	parent = get_parent()
	print(str(name)+"'s Parent is "+str(parent))
	print("Player Screen has finished loading...")
	print($"/root/MultiplayerGlobals".number_of_players)
	print(str(get_size()))
	number_of_players = $"/root/MultiplayerGlobals".number_of_players
	
	if number_of_players == 0:
		set_size(Vector2(1920,1080))
	
	if number_of_players == 1:
		set_size(Vector2(960,1080))
#		parent.set_position(Vector2(961,0))
	
	if number_of_players == 2:
		set_size(Vector2(540,960))
#		parent.set_position(Vector2(0,541))
		
	if number_of_players == 3:
		set_size(Vector2(540,960))
#		parent.set_position(Vector2(961,541))
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	number_of_players = $"/root/MultiplayerGlobals".number_of_players
	
	if size_update_timer > 0.00:
		size_update_timer-=1*delta
		
	if size_update_timer < 0.01:
		if number_of_players == 0:
			set_size(Vector2(1920,1080))
#			parent._set_position(Vector2(0,0))
		
		if number_of_players == 1:
			set_size(Vector2(960,1080))
#			parent._set_position(Vector2(961,0))
		
		if number_of_players == 2:
			set_size(Vector2(960,540))
#			parent._set_position(Vector2(0,541))
			
		if number_of_players == 3:
			set_size(Vector2(960,540))
#			parent._set_position(Vector2(961,541))
		
		size_update_timer = default_size_update_timer
	
	pass
