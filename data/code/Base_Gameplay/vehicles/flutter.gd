extends Spatial
export var hover = false
export var default_hp = 1024
var hp = default_hp
export var respawn_time = 15
var max_rotation = -55
var current_rotation = 0
var default_rotation = Vector3()
var fall_timer = 51
var recoil = 5
var respawn_timer = 61
export var team = 0
# Declare member variables here. Examples:
# var a = 2
# var b = "text"


# Called when the node enters the scene tree for the first time.
func _ready():
	if team == 1:
		$"0a20_high".queue_free()
		$AnimationPlayer.queue_free()
		
	if team == 0:
		$drache/AnimationPlayer2.queue_free()
		$drache.queue_free()
	
	default_rotation = get_rotation_degrees()
	if hover == true:
		$AnimationPlayer.play("hover")
		$drache/AnimationPlayer2.play("hover")
		$"0a20_high/fin".queue_free()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if respawn_timer > 0.00 and hp < 1.00:
		respawn_timer-=1*delta
		if respawn_timer < 0.01:
			respawn()
	
	if Input.is_action_just_pressed("hit_the_player"):
		hp = -1
	
	if hp < 0.01:
		fall_timer -=1*delta
		if team == 0:
			$AnimationPlayer.play("going_down")
		
		if team == 1:
			$drache/AnimationPlayer2.play("going_down")
		
		current_rotation-=2.5*delta
		if current_rotation < max_rotation:
			current_rotation = max_rotation
		set_rotation_degrees(Vector3(current_rotation,default_rotation.y,default_rotation.z))
		
		if fall_timer < 0.01:
			set_visible(false)
			if team == 0:
				$AnimationPlayer.stop()
				
			if team == 1:
				$drache/AnimationPlayer2.stop()
	
	if team == 0:
		if not $AnimationPlayer.is_playing():
			print("going down has finished")
			$"0a20_high/Skeleton/Mesh_0/StaticBody".set_collision_layer_bit(0,false)
			$"0a20_high/Skeleton/Mesh_0/StaticBody".set_collision_layer_bit(0,false)
			$"0a20_high/Skeleton/Mesh_0/StaticBody".set_collision_layer_bit(22,true)
			$"0a20_high/Skeleton/Mesh_0/StaticBody".set_collision_layer_bit(22,true)
		
		pass
	
	if team == 1:
		if not $drache/AnimationPlayer2.is_playing():
			print("going down has finished for drache")
			$drache/Mesh_0/StaticBody.set_collision_layer_bit(0,false)
			$drache/Mesh_0/StaticBody.set_collision_layer_bit(0,false)
			$drache/Mesh_0/StaticBody.set_collision_layer_bit(22,true)
			$drache/Mesh_0/StaticBody.set_collision_layer_bit(22,true)
		
		pass


func respawn():
	hp = default_hp
	if team == 0:
		$AnimationPlayer.play("hover")
		$"0a20_high/Skeleton/Mesh_0/StaticBody".set_collision_layer_bit(0,true)
		$"0a20_high/Skeleton/Mesh_0/StaticBody".set_collision_layer_bit(0,true)
		$"0a20_high/Skeleton/Mesh_0/StaticBody".set_collision_layer_bit(22,false)
		$"0a20_high/Skeleton/Mesh_0/StaticBody".set_collision_layer_bit(22,false)
	
	if team == 1:
		$drache/AnimationPlayer2.play("hover")
		$drache/Mesh_0/StaticBody.set_collision_layer_bit(22,false)
		$drache/Mesh_0/StaticBody.set_collision_layer_bit(22,false)
		$drache/Mesh_0/StaticBody.set_collision_layer_bit(0,true)
		$drache/Mesh_0/StaticBody.set_collision_layer_bit(0,true)
	
	current_rotation = 0
	set_rotation_degrees(default_rotation)
	fall_timer = 51
	respawn_timer = 61
	set_visible(true)
	
	pass

func check_damage(oncoming_damage):
	hp-=oncoming_damage
	$flutter_hit_sfx.play()
	pass


func _on_flutter_damage_zone_area_entered(area):
	var area_parent = area.get_parent().get_parent()
	print("Hit by buster shot")
	hp-=area.get_parent().get_parent().power*5
	print("HP "+str(hp))
	$flutter_hit_sfx.play()
	area_parent.remove_me()
	pass # Replace with function body.


func _on_drache_damage_zone_area_entered(area):
	var area_parent = area.get_parent().get_parent()
	print("Hit by buster shot")
	hp-=area.get_parent().get_parent().power*5
	print("HP "+str(hp))
	$flutter_hit_sfx.play()
	area_parent.remove_me()
	pass # Replace with function body.
