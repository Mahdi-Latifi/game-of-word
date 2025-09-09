extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready():
	update.save_file()
	Global.Load_file()
	$Timer.start()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	
	pass


func _on_timer_timeout():
	get_tree().change_scene_to_file("res://scene/Menu/test_menu.tscn")
	pass # Replace with function body.
