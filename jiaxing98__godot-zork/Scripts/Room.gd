class_name Room
extends PanelContainer


@export var room_name: String = "Room Name"
@export var room_description: String = "Room Description"

var exits: Dictionary = {}


func connect_exit(direction: String, room: Room):
	match direction:
		"west":
			exits[direction] = room
			room.exits["east"] = self
		"east":
			exits[direction] = room
			room.exits["west"] = self
		"north":
			exits[direction] = room
			room.exits["south"] = self
		"south":
			exits[direction] = room
			room.exits["north"] = self
		_:
			printerr("Tried to connect invalid direction: %s", direction)
