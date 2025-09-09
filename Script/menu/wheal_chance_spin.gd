extends	Sprite2D

var spinning= false
var spin_velocity=0
var friction=0.98

# Called when the node enters the scene tree for the first time.
func _ready():
	self.centered=true
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	if spinning:
		if spin_velocity!=0:
			var current_angle=self.rotation
			current_angle += spin_velocity *delta
			spin_velocity*=friction
			if abs(spin_velocity)<0.01:
				print("ss")
				spinning=false
				spin_velocity=0
				get_parent().rotate_stop=true
			self.rotation=current_angle
	pass



