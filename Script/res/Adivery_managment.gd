extends Adivery

signal is_loaded
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_on_rewarded_ad_loaded(advertisement):
	print("yes")
	is_loaded.emit()
