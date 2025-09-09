class_name Memory
extends Object

const path="user://data.cfg"

static var file:ConfigFile

static func check_file():
	if not file:
		file = ConfigFile.new()
		file.load(path)


static func get_data(section: String, key: String, default: Variant)->Variant:
	check_file()
	return file.get_value(section,key,default)

static func set_data(section: String, key: String, default: Variant)->void:
	check_file()
	file.set_value(section,key,default)
	file.save(path)
