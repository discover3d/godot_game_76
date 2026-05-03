extends Node


var current_room = null


func setup(starting_room) -> String:
	return change_room(starting_room)


func process_command(input: String) -> String:
	var words = input.to_lower().split(" ", false)
	
	if words.size() < 1:
		return "Error: no words are parsed"
	
	var first_word = words[0]
	var second_word = "" if words.size() != 2 else words[1]
	
	match first_word:
		"help":
			return help()
		"go":
			return go(second_word)
		_:
			return "Unrecognized command - please try again."


func help() -> String:
	return "You can use these commands: go [location]"


func go(second_word: String)-> String:
	if second_word.is_empty():
		return "Go Where?"
	
	if current_room.exits.keys().has(second_word):
		var change_response = change_room(current_room.exits[second_word])
		var string_array = PackedStringArray([
			 "You go %s." % second_word,
			change_response,
		])
		return "\n".join(string_array)
	else:
		return "This room has no exit in that direction!"


func change_room(new_room: Room) -> String:
	current_room = new_room
	var exit_string = " ".join(PackedStringArray(new_room.exits.keys()))
	var string_array = PackedStringArray([
		"You are now in %s." % new_room.room_name,
		"It is %s." % new_room.room_description,
		"Exits: %s" % exit_string,
	])
	
	var strings = "\n".join(string_array)
	return strings
