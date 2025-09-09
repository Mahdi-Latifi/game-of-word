extends TextureButton

var res_in_the_game=Global.get_res_int_the_game()
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_pressed():
	if(Global.energy > 0):	
		Global.energy-=1
		var path = "res://Update/"
		Memory.set_data("res_in_the_game","enegy",Global.energy)
		get_tree().paused=false
		get_tree().reload_current_scene()
	pass # Replace with function body.
