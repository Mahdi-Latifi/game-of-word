extends TouchScreenButton

class_name containers

var word
var level_char_to_int
var container_press=false
var still_on
signal correct
@export var choose_correct=false

func _ready():
	get_parent().get_parent().connect("parent_ready",custom_ready)
func custom_ready():
	
	level_char_to_int=self.name
	word=get_parent().get_parent().Sentence[level_char_to_int.to_int()]
	$number.text=str(get_parent().get_parent().alphabet[word])
	self.texture_normal=preload("res://GFx/level/containeryellow.png")
	self.texture_pressed=preload("res://GFx/level/containeyellowpress.png")
	correct.connect(get_parent().get_parent().player_correct_choose)
	
func _process(delta):
	if choose_correct:
		$Label.text=word
		self.texture_normal=preload("res://GFx/level/containergreen.png")
		self.process_mode=4
		
	if Input.is_action_just_pressed("container") and not container_press and still_on:
		still_on=false
		self.texture_normal=preload("res://GFx/level/containeryellow.png")
		
	elif Input.is_action_just_pressed("container") and container_press:	
		still_on=true
		container_press=false
	
	#if still_on:
	#	
	#	var text=InputEvent.as_text()
	#	if Input.is_action_pressed(word):
	#		$Label.text=word
	#	elif Input.is_action_pressed(word):
	#		get_parent().wrong_answer_count+=1


func _input(event):
	if still_on:
		if event is InputEventAction:
			if Input.is_action_just_pressed(event.action):
				match event.action:
					word:
						$Label.text=word
						self.texture_normal=preload("res://GFx/level/containergreen.png")
						choose_correct=true
						correct.emit()
						self.process_mode=4
					"container":
						pass
					_:
						get_parent().get_parent().wrong_answer_count+=1
						 

func _on_pressed():
	container_press=true
	self.texture_normal=preload("res://GFx/level/containeyellowpress.png")
