extends Spatial
var is_grabbed = false
var player = null
var purple_key_spr = load("res://data/Assets/starter_key_purple.png")
var card_key_spr = load("res://data/models/ruin_misc/keys/card_key.png")
var sub_key_spr = load("res://data/models/ruin_misc/keys/sub_city_key.png")
export var purple = false
export var card = false
export var sub_key = false
export var game_mode = 0

# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	if purple == true:
		$key.set_texture(purple_key_spr)
	
	if $"/root/MultiplayerGlobals".gamemode == "CTR":
		print(str(self)+": Starter Key switching to CTR mode!")


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass


func _on_key_grab_body_entered(body):
	if body is Player and visible == true:
		if not body.team == 4:
			$key_sfx.play()
			$"/root/MultiplayerGlobals".keys_have+=1
			set_visible(false)
	pass # Replace with function body.



