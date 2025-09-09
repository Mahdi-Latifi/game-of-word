extends CanvasLayer
var answers=[]
var correct_one
var attempt=2
const win_screen=preload("res://scene/win_screen.tscn")
# Called when the node enters the scene tree for the first time.
func _ready():
	$MarginContainer/Panel/CenterContainer/VBoxContainer/CenterContainer/question.text=get_parent().Sentence
	answers=Global.answers_to_questions[get_parent().name].duplicate()
	correct_one=answers[0]
	answers.shuffle()
	$MarginContainer/Panel/CenterContainer/VBoxContainer/HBoxContainer/first_answer/Lable_1.text=answers[0]
	$MarginContainer/Panel/CenterContainer/VBoxContainer/HBoxContainer/second_answer/Label_2.text=answers[1]
	$MarginContainer/Panel/CenterContainer/VBoxContainer/HBoxContainer/third_answer/Label_3.text=answers[2]
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_first_answer_pressed():
	if $MarginContainer/Panel/CenterContainer/VBoxContainer/HBoxContainer/first_answer/Lable_1.text==correct_one:
		make_win_screen()
	else:
		attempt-=1
		$MarginContainer/Panel/CenterContainer/VBoxContainer/HBoxContainer/first_answer.disabled=true
	pass


func _on_second_answer_pressed():
	if $MarginContainer/Panel/CenterContainer/VBoxContainer/HBoxContainer/second_answer/Label_2.text==correct_one:
		make_win_screen()
	else:
		attempt-=1
		$MarginContainer/Panel/CenterContainer/VBoxContainer/HBoxContainer/second_answer.disabled=true


func _on_third_answer_pressed():
	if $MarginContainer/Panel/CenterContainer/VBoxContainer/HBoxContainer/third_answer/Label_3.text==correct_one:
		make_win_screen()
	else:
		attempt-=1
		$MarginContainer/Panel/CenterContainer/VBoxContainer/HBoxContainer/third_answer.disabled=true
	
func make_win_screen():
	var get_coin12
	var win_screen_make=win_screen.instantiate()
	if not Global.win_condition[get_parent().name][0]:
		get_coin12=attempt*10
		win_screen_make.get_coin=get_coin12
		win_screen_make.attempt=2-attempt
	else:
		get_coin12=Global.win_condition[get_parent().name][2]*10
		win_screen_make.get_coin=get_coin12
		win_screen_make.attempt=0
	get_parent().add_child(win_screen_make)
	self.queue_free()
