extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_resume_pressed():
	get_tree().paused=false
	self.queue_free()
	pass # Replace with function body.


func _on_settings_pressed():
	self.hide()
	var settings=preload("res://scene/Menu/settings.tscn").instantiate()
	settings.mode_process=Node.PROCESS_MODE_ALWAYS
	add_child(settings)
	self.process_mode=Node.PROCESS_MODE_DISABLED
	pass # Replace with function body.


func _on_menu_pressed():
	get_tree().paused=false
	get_tree().change_scene_to_file("res://scene/Menu/test_menu.tscn")
	pass # Replace with function body.
