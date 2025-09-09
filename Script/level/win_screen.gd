extends CanvasLayer
var get_coin
var i=0
var j=0
var timer1=false
var timer2=false
var attempt
# Called when the node enters the scene tree for the first time.
func _ready():
	var name_parent=get_parent().name.to_int()
	if not Global.win_condition[str(name_parent)][0]:
		get_coin+=20
		Global.coin+=get_coin
		Global.win_condition[str(name_parent)]=[true,true,attempt]
		Global.win_condition[str(name_parent+1)]=[false,true,attempt]
		Memory.set_data("win_condition",str(name_parent),[true,true,attempt])
		Memory.set_data("win_condition",str(name_parent+1),[false,true,attempt])
		Memory.set_data("res_in_the_game","coin",Global.coin)
	else:
		Global.coin+=get_coin
	$MarginContainer/Panel/get_coin/Timer1.start()	
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	
	if get_coin>=j and timer1:
		$MarginContainer/Panel/get_coin/coin.text=str(j)
		j+=1
	if Global.coin>=i and timer2:
		$MarginContainer/Panel/all_coin/coin.text=str(i)
		i+=1

func _on_menu_pressed():
	get_tree().paused=false
	get_tree().change_scene_to_file("res://scene/Menu/test_menu.tscn")

func _on_level_menu_pressed():
	get_tree().paused=false
	get_tree().change_scene_to_file("res://scene/Levels/Level_choose.tscn")

func _on_next_level_pressed():
	var level_number=get_parent().name.to_int()
	level_number+=1
	level_number=str(level_number)
	get_tree().paused=false
	get_tree().change_scene_to_file("res://scene/Levels/"+str(get_parent().name.to_int()+1)+".tscn")
	print("res://scene/Levels/"+str(get_parent().name.to_int()+1)+".tscn")

func _on_timer_1_timeout():
	timer1=true
	$MarginContainer/Panel/get_coin/Timer1.stop()
	$MarginContainer/Panel/all_coin/Timer2.start()

func _on_timer_2_timeout():
	$MarginContainer/Panel/all_coin/Timer2.stop()
	timer2=true
