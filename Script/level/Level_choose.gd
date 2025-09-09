extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready():
	var path
	var disable=false
	for i in $MarginContainer/FlowContainer.get_children():
		if i is TextureButton:
			if not Global.win_condition[i.name][1] and i.name !="1":
				i.texture_normal=preload("res://GFx/level/containeyellowpress.png")
				i.process_mode=4
	get_tree().get_root().go_back_requested.connect(_on_back_pressed)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass




func _on_back_pressed():
	get_tree().change_scene_to_file("res://scene/Menu/test_menu.tscn")
	pass # Replace with function body.
