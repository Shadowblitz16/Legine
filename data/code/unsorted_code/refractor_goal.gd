extends Area
export var team = 9999
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta):
#	pass


func _on_refractor_goal_body_entered(body):
	if body is Player:
		print("Someone is nearby their team is "+str(body.team))
		if body.team == team:
			if body.has_refractor == true:
				$goal_sfx.play()
				print(str(body.character)+":"+body.nickname+" has stashed the refractor!")
				
				if body.team == 0:
					$"/root/MultiplayerGlobals".digger_team_score+=body.held_refractors
					body.held_refractors = 0
					print("Digger Score is : "+str($"/root/MultiplayerGlobals".digger_team_score))
				
				if body.team == 1:
					$"/root/MultiplayerGlobals".pirate_team_score+=body.held_refractors
					body.held_refractors = 0
					print("Pirate Score is : "+str($"/root/MultiplayerGlobals".pirate_team_score))
				
				body.has_refractor = false
		
	pass # Replace with function body.
