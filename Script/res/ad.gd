extends TextureButton


# Called when the node enters the scene tree for the first time.
func _ready():
	Global.is_loaded.connect(func():
		self.disabled=false
		)
	Global.is_shown.connect(func():
		self.disabled=true
		)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if Global.loaded:
		Global.is_loaded.emit()
	pass

func _on_pressed():
	Global.show_ad()
	pass # Replace with function body.
