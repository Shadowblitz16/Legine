extends Area
var attack_strength = 0
var power = 0
var parent = null
onready var team = get_parent().team
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	parent = get_parent()
	attack_strength = parent.power
	team = parent.team
	power = attack_strength

	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	print("This mob's team is "+str(team))
#	pass
