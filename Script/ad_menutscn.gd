extends CanvasLayer

signal rotate_wheal
signal update_res
signal calaculate_time
# Called when the node enters the scene tree for the first time.
func _ready():
	update_res.connect(get_parent().update_all)
	calaculate_time.connect($MarginContainer/Panel/HBoxContainer/daily/background.calculate_time)
	daily_reward_enable()
	get_tree().get_root().go_back_requested.connect(_on_back_button_pressed)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_daily_pressed():
	rotate_wheal.emit()
	$MarginContainer/Panel/HBoxContainer/daily.disabled=true
	Global.World_time=Time.get_datetime_string_from_system(true)
	Memory.set_data("time","time_string",Time.get_datetime_string_from_system(true))
	daily_reward_enable()
	pass # Replace with function body.

func updat_all():
	get_parent().process_mode=Node.PROCESS_MODE_INHERIT
	update_res.emit()


func _on_back_button_pressed():
	update_res.emit()
	get_parent().process_mode=Node.PROCESS_MODE_INHERIT
	self.queue_free()
	pass # Replace with function body.

func daily_reward_enable():
	var system_time=Time.get_unix_time_from_system()
	var target_time=system_time-Time.get_unix_time_from_datetime_string(Global.World_time)
	if target_time>=86400.0:
		$MarginContainer/Panel/HBoxContainer/daily.disabled=false
	else:
		$MarginContainer/Panel/HBoxContainer/daily.disabled=true
		$MarginContainer/Panel/HBoxContainer/daily/background.target_time=86400.0-target_time
		calaculate_time.emit()
		

func _on_ad_pressed():
	pass # Replace with function body.
