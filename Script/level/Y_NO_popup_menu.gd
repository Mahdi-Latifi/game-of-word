extends CanvasLayer

signal YES
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_yes_pressed():
	get_tree().paused=false
	YES.emit()
	self.queue_free()
	pass # Replace with function body.


func _on_no_pressed():
	get_tree().paused=false
	self.queue_free()
	pass # Replace with function body.

func change_text(text):
	$Panel/Label.text=text
