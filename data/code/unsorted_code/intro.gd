extends Spatial
var flutter_node = null
var hover = 0.5
var timer = 0
var play_intro = 0
var parent = null
var start = false
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	parent = get_node_or_null("../")
	print("Intro Parent is : "+str(parent))
	if start == false:
		set_process(false)
#	OS.set_window_maximized(true)
	flutter_node = get_node_or_null("flutter_intro/0a20_high")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if play_intro == 0:
		$intro_dialogue.play()
		play_intro = 1
	
	timer+=1*delta
	$scene_timer.text = str(round(timer))
	if Input.is_action_just_pressed("use_door_p1"):
		$Camera/text_mesh.set_translation($Camera/text_mesh.default_translation)
	
	$Camera.translate(Vector3(-0.20*delta,0,0))
	
	$Camera/text_mesh.translate(Vector3(0,0.365*delta,0))
	
	$cloud_mesh.translate(Vector3(0.01*delta,0,0))
	if timer < 103:
		flutter_node.translate(Vector3(0,5.5*delta,1.125*delta))
	
	if timer >= 103:
		flutter_node.translate(Vector3(0,2.5*delta,0.25*delta))
		parent.fade_in = false
					
	if timer >= 107:
		if not parent == null:
			if "intro_finished" in parent:
#				print("Intro control found in parent.")
				if parent.intro_finished == -1:
					print(parent.intro_finished)
					parent.fade_alpha = 0.02
					parent.fade_in = false
					parent.fade_out = true
					parent.intro_finished = 1
					parent.intro_node = self
			if parent.fade_alpha > 0.99:
				parent.fade_alpha = 1.00
				parent.fade_out = false
				parent.fade_in = true
				var main_menu_node = get_parent().get_node("main_menu")
				main_menu_node.set_process(true)
				main_menu_node.set_visible(true)
				parent.intro_node = null
				queue_free()
	pass





