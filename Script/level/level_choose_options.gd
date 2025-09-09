extends TextureButton


# Called when the node enters the scene tree for the first time.
func _ready():
	$Label_menu.text=self.name
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func _on_pressed():
	var change_file="res://scene/Levels/"+self.name+".tscn"
	get_tree().change_scene_to_file(change_file)
	pass # Replace with function body.
