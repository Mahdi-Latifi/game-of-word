extends Node2D

@export var parent:CanvasLayer
@export var child:Sprite2D
var time_out=false
var rotate_stop=false


signal update_thing2
# Called when the node enters the scene tree for the first time.
func _ready():
	parent.rotate_wheal.connect(rotate_it)
	update_thing2.connect(parent.updat_all)
	Global.reward.connect(rotate_it)
	pass # Replace with function body.

func _process(delta):
	if rotate_stop:
		for i in range(-90,-79):
			$point2.position=Vector2(0,i)
		rotate_stop=false
	pass
	
func rotate_it():
	$point2.position=Vector2(0,-90)
	child.spin_velocity=randf_range(200,500)
	child.spinning=true
	

func _on_point_2_area_entered(area):
	if not rotate_stop:
		match area.type:
			0:
				Global.key+=area.number
				Memory.set_data("res_in_the_game","key",Global.key)
			1:
				Global.coin+=area.number
				Memory.set_data("res_in_the_game","coin",Global.coin)
			2:
				Global.energy+=area.number
				Memory.set_data("res_in_the_game","energy",Global.energy)
		update_thing2.emit()
		


func _on_timer_timeout():
	print("ok")
	time_out=true
	pass # Replace with function body.
