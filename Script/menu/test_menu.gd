extends CanvasLayer



const wheal_scene=preload("res://scene/Menu/ad_menutscn.tscn")
const settings=preload("res://scene/Menu/settings.tscn")
const Y_no_popup_menu=preload("res://scene/Levels/in_level/Y_NO_popup_menu.tscn")

func _ready():
	get_viewport().size=DisplayServer.screen_get_size()
	#get_viewport().size=Vector2(720,1080)
	$HBoxContainer/Coin/coin_number.text=str(Global.coin)
	$HBoxContainer/Key/Label.text=str(Global.key)
	$"HBoxContainer/Energy/energy number".text=str(Global.energy)
	
func _process(delta):
	pass


func _on_menu_pressed():
	get_tree().change_scene_to_file("res://scene/Levels/Level_choose.tscn")
	pass


func _on_wheal_chance_pressed():
	var wheal_scene_child=wheal_scene.instantiate()
	add_child(wheal_scene_child)
	self.process_mode=Node.PROCESS_MODE_DISABLED
	pass # Replace with function body.
	
func update_all():
	$HBoxContainer/Coin/coin_number.text=str(Global.coin)
	$HBoxContainer/Key/Label.text=str(Global.key)
	$"HBoxContainer/Energy/energy number".text=str(Global.energy)
	self.process_mode=Node.PROCESS_MODE_DISABLED


func _on_settings_pressed():
	var settings2=settings.instantiate()
	settings2.mode_process=Node.PROCESS_MODE_INHERIT
	self.add_child(settings2)
	self.process_mode=Node.PROCESS_MODE_DISABLED
	pass # Replace with function body.


func _on_exit_pressed():
	var y_no_popup_menu=Y_no_popup_menu.instantiate()
	self.add_child(y_no_popup_menu)
	y_no_popup_menu.change_text("اایا میخواهید خارج شوید؟")
	y_no_popup_menu.YES.connect(func (): get_tree().quit())
	get_tree().paused=true
	pass # Replace with function body.

