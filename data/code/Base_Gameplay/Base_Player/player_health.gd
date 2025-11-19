extends Label
# Declare member variables here. Examples:
# var a = 2
# var b = "text"
var hp = 2
var maxhp = 5
var life_shield = 1
var life_updater = 0.1
var gui_number = 0
var parent = null
var bars = 3.00
var bar_color = Color(255,219,52,1)
var bar_bg_color = Color(0,0,0,1)

# Called when the node enters the scene tree for the first time.
func _ready():
	parent = get_parent().get_parent()
#	print("HP's parent is "+str(parent.name))
	gui_number = parent.my_player_number
	$life_gauge.play("default")
	if bars > 0:
		$hp_bg.set_visible(true)
	
	if bars < 1:
		$hp_bg.set_visible(false)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if not parent == null:
		update_hp()
		
		if life_updater > 0.00:
			life_updater-=1*delta
		
		if life_updater < 0.01:
			life_shield = parent.life_shield
			if life_shield == 1:
				$life_gauge.play("default")
				
			if life_shield == 0:
				$life_gauge.play("shield_broken")
				
			if life_shield == 2:
				$life_gauge.play("shield_broken")
				
			if life_shield == 0 and parent.hp < 1:
				$life_gauge.play("shield_broken")
				
			if life_shield == -99 and parent.hp < 1:
				$life_gauge.play("shield_broken")
				
				
			life_updater = 0.1
		
		
		$hp_bar.max_value = 128
		$hp_bar.min_value = 0
		$hp_bar.value = parent.hp
		
		$special_bar.max_value = parent.max_special_weapon_energy
		$special_bar.min_value = 0
		$special_bar.value = parent.special_weapon_energy
		
	
	pass


func update_hp():
	bars = parent.bars
	hp = parent.hp
	if bars > 0.99:
		$hp_bg.set_visible(true)
	
	if bars < 1:
		$hp_bg.set_visible(false)
		
	$hp_bg.set_self_modulate(bar_bg_color)
	$hp_bar.set_self_modulate(bar_color)
	
	if bars < 1.00:
		bar_color = $"/root/DefaultColors".DarkOrange
		bar_bg_color = $"/root/DefaultColors".DarkGray
	
	if bars > 0.99 and bars < 2.00:
		bar_color = $"/root/DefaultColors".Yellow
		bar_bg_color = $"/root/DefaultColors".Orange
	
	if bars > 1.99 and bars < 3.00:
		bar_color = $"/root/DefaultColors".SpringGreen
		bar_bg_color = $"/root/DefaultColors".EarthYellow
		
	if bars > 2.99 and bars < 3.99:
		bar_color = Color("#00DCDC")
		bar_bg_color = $"/root/DefaultColors".Green
		
	if bars > 3.99 and bars < 4.99:
		bar_color = $"/root/DefaultColors".Violet
		bar_bg_color = $"/root/DefaultColors".DarkCyan
		
		
	if bars > 4.99 and bars < 5.99:
		bar_color = $"/root/DefaultColors".WhiteSmoke
		bar_bg_color = $"/root/DefaultColors".DarkViolet
		
		
	if bars > 5.99:
		bar_color = $"/root/DefaultColors".WhiteSmoke
		bar_bg_color = $"/root/DefaultColors".Silver










