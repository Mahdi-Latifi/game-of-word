extends CanvasLayer

var Sentence
var numbers = []
var alphabet={}
var wrong_answer_count=0
var container_children=[]
var correct_answer_count=0

const Game_over_screen=preload("res://scene/Levels/in_level/gameoverscreen.tscn")
const Y_NO_screen=preload("res://scene/Levels/in_level/Y_NO_popup_menu.tscn")
const ask_win_question=preload("res://scene/Levels/in_level/ask_win_question.tscn")
const pause_menu=preload("res://scene/Levels/in_level/paused.tscn")

signal parent_ready
signal key_press

func _ready():
	Sentence=Global.get_Level_Strings()[self.name]
	for i in $Control.get_children():
		if i.is_in_group("word_container"):
			container_children.append(i)
			if i.choose_correct:
				correct_answer_count+=1
			
	#Sentence=Global.get_Level_Strings()[1]
	
	for i in range(1, 33):
		numbers.append(i)
	numbers.shuffle()
	alphabet={
		"ا" : numbers[0],
		"ب" : numbers[1],
		"پ" : numbers[2],
		"ت" : numbers[3],
		"ث" : numbers[4],
		"ج" : numbers[5],
		"چ" : numbers[6],
		"ح" : numbers[7],
		"خ" : numbers[8],
		"د" : numbers[9],
		"ذ" : numbers[10],
		"ر" : numbers[11],
		"ز" : numbers[12],
		"ژ" : numbers[13],
		"س" : numbers[14],
		"ش" : numbers[15],
		"ص" : numbers[16],
		"ض" : numbers[17],
		"ط" : numbers[18],
		"ظ" : numbers[19],
		"ع" : numbers[20],
		"غ" : numbers[21],
		"ف" : numbers[22],
		"ق" : numbers[23],
		"ک" : numbers[24],
		"گ" : numbers[25],
		"ل" : numbers[26],
		"م" : numbers[27],
		"ن" : numbers[28],
		"ه" : numbers[29],
		"و" : numbers[30],
		"ی" : numbers[31],
	}
	$Level_name.text=Sentence
	$HBoxcontainer/CenterContainer/coin_number.text=str(Global.coin)
	$Control/Key/Key_numbe.text=str(Global.key)
	emit_signal("parent_ready")
	


func _process(delta):
	match wrong_answer_count:
		1:
			$HBoxContainer/wrong1.change_to_wrong=true
		2:
			$HBoxContainer/wrong2.change_to_wrong=true
		3:
			$HBoxContainer/wrong3.change_to_wrong=true
			call_deferred("game_over_loose")
	
	if correct_answer_count==len(container_children):
		call_deferred("Win_question")
		


func game_over_loose():
	var game_over=Game_over_screen.instantiate()
	add_child(game_over)
	get_tree().paused=true


func player_correct_choose():
	correct_answer_count+=1

func Win_question():
	var a_k=ask_win_question.instantiate()
	add_child(a_k)
	get_tree().paused=true
	
func _on_key_pressed():
	if Global.key>0:
		var Y_No=Y_NO_screen.instantiate()
		add_child(Y_No)
		get_tree().paused=true
		Y_No.connect("YES",_on_key_pressed_Yes)
	pass 

func _on_key_pressed_Yes():
	var random_number =randi_range(0,len(Sentence))
	var NO_correct_child=[]
	for i in container_children:
		if not i.choose_correct:
			NO_correct_child.append(i)
	NO_correct_child[randi_range(0,len(NO_correct_child)-1)].choose_correct=true
	correct_answer_count+=1
	
	Global.key-=1
	Memory.set_data("res_in_the_game","key",Global.key)
	$Control/Key/Key_numbe.text=str(Global.key)
	pass


func _on_setting_pressed():
	var pause1=pause_menu.instantiate()
	self.add_child(pause1)
	get_tree().paused=true
	pass # Replace with function body.
