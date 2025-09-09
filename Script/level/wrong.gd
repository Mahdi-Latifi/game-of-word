extends Sprite2D

var change_to_wrong
# Called when the node enters the scene tree for the first time.
func _ready():
	change_to_wrong=false
	self.texture=preload("res://GFx/level/answer.png")

func _process(delta):
	if change_to_wrong:
		self.texture=preload("res://GFx/level/wrong_answer.png")
	
