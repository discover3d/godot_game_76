extends Control

const InputResponse = preload("res://Prefabs/InputResponse.tscn")
const Response = preload("res://Prefabs/Response.tscn")

@export var max_lines_remembered:int = 20

@onready var cmd = $CommandProcessor
@onready var roomManager = $RoomManager
@onready var history = $Background/MarginContainer/Columns/GameInfo/ScrollContainer/History
@onready var scroll = $Background/MarginContainer/Columns/GameInfo/ScrollContainer
@onready var scrollbar = scroll.get_v_scroll_bar()

var max_scroll_length: int = 0


func _ready() -> void:
	scrollbar.changed.connect(_on_scrollbar_changed)
	max_scroll_length = scrollbar.max_value
	
	create_respond("Welcome to the retro text adventure! You can type 'help' to see the available commands")
	
	var initial_text = cmd.setup(roomManager.get_child(0))
	create_respond(initial_text)


func create_respond(response_text: String):
	var response = Response.instantiate()
	response.text = response_text
	add_response_to_game(response)


func _on_scrollbar_changed():
	if max_scroll_length != scrollbar.max_value:
		max_scroll_length = scrollbar.max_value
		scroll.scroll_vertical = max_scroll_length


func _on_input_text_submitted(new_text: String) -> void:
	if new_text.is_empty():
		return

	var input_response = InputResponse.instantiate()
	var response = cmd.process_command(new_text)
	input_response.set_text(new_text, response)
	add_response_to_game(input_response)


func add_response_to_game(response: Control):
	history.add_child(response)
	delete_history_beyond_limit()


func delete_history_beyond_limit():
	if history.get_child_count() >= max_lines_remembered:
		var rows_to_forget = history.get_child_count() - max_lines_remembered
		for i in range(rows_to_forget):
			history.get_child(i).queue_free()
