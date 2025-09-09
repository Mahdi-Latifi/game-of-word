extends TextureRect

var target_time
var hour=0
var minute=0
var sec=0

# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	$HBoxContainer/hour.text=str(hour)
	$HBoxContainer/minute.text=str(minute)
	$HBoxContainer/sec.text=str(sec)
	pass


func _on_timer_timeout():
	if sec==0:
		if minute==0:
			if hour!=0:
				hour-=1
				minute=59
				sec=59
			else:
				$Timer.stop()
		else:
			minute-=1
			sec=59
	else:
		sec-=1
	
	pass # Replace with function body.

func calculate_time():
	var temp=target_time
	if temp/3600:
		hour=int(temp/3600)
		temp-=(hour*3600)
	if temp/60:
		minute=int(temp/60)
		temp-=minute*60
	sec=int(temp)
	$Timer.start()
	$HBoxContainer/hour.text=str(hour)
	$HBoxContainer/minute.text=str(minute)
	$HBoxContainer/sec.text=str(sec)
	pass
