extends Node

const LEVER_ON = preload("res://assets/leveron.png")
const LEVER_OFF = preload("res://assets/leveroff.png")
const LEVER_NEUTRAL = preload("res://assets/leverneutral.png")

var current_puzzle: String = ""
var puzzle_completed: bool = false
#DIALOGUE VARS START
var can_interact: bool = false
var file_needed: String = ""
var interact_text_show: bool = false
var text_box_open: bool = false
var text_box_control_visible: bool = false
var press_to_continue_visible: bool = false
var text_box_content: String = ""
var quit_visible: bool = false
var character_name: String = ""
var skipping: int
var wait1: int
var wait2: int #  the total waiting time (in ms) is  wait1 * 10^wait2
#DIALOGUE VARS END

func _initiate_dialog():
	text_box_open = true
	can_interact = false
	var content = _read_file(file_needed)
	text_box_control_visible = true
	for character in content:
		if skipping == 2:
			wait1 = int(character)
			skipping -= 1
			continue
		if skipping == 1:
			wait2 = int(character)
			var waiting_time = wait1 * pow(10, wait2) / 1000.0
			await get_tree().create_timer(waiting_time).timeout
			skipping = 0
			text_box_content = ""
			continue
		if skipping == -1:
			var waiting_time = int(character) / 10.0
			await get_tree().create_timer(waiting_time).timeout
			skipping = 0 
			continue
		if character == "[":
			text_box_content = ""
			can_interact = false
			quit_visible = false
			text_box_control_visible = false
			text_box_open = false
			return
		if character == '}':
			skipping = -1
			continue
		if character == "]":
			press_to_continue_visible = true
			var choice := await _wait_for_choice()
			text_box_content = ""
			press_to_continue_visible = false
			if choice == "leave":
				text_box_content = ""
				can_interact = false
				quit_visible = false
				text_box_control_visible = false
				text_box_open = false
				return
			continue
		if character == "|":
			skipping = 2
			continue
		text_box_content += character
		await get_tree().create_timer(0.02).timeout
	quit_visible = true
	while true:
		await get_tree().process_frame
		if Input.is_action_just_pressed("leave"):
			text_box_content = ""
			can_interact = true
			quit_visible = false
			text_box_control_visible = false
			text_box_open = false
			return
			
			
func _wait_for_choice() -> String:
	while true:
		await get_tree().process_frame
		if Input.is_action_just_pressed("interact"):
			return "interact"
		if Input.is_action_just_pressed("leave"):
			return "leave"
	return "" # so that it compiles
	
func _read_file(path: String) -> String:
	var file = FileAccess.open(path, FileAccess.READ)
	return file.get_as_text()
