extends CanvasLayer

var mode_process
# Called when the node enters the scene tree for the first time.
func _ready():
	if Memory.get_data("settings","sound_settings",false):
		$Panel/CheckButton.button_pressed=true
	$Panel.custom_minimum_size=DisplayServer.screen_get_size()/2
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_back_pressed():
	get_parent().process_mode=mode_process
	get_parent().show()
	self.queue_free()
	pass # Replace with function body.


func _on_check_button_pressed():
	if $Panel/CheckButton.button_pressed:
		Global.start_play()
	else:
		Global.stop_play()
	Memory.set_data("settings","sound_settings",$Panel/CheckButton.button_pressed)
	pass # Replace with function body.
