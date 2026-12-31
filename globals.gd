extends Node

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
	Globals.text_box_open = true
	Globals.can_interact = false
	var content = _read_file(Globals.file_needed)
	Globals.text_box_control_visible = true
	for character in content:
		if Globals.skipping == 2:
			Globals.wait1 = int(character)
			Globals.skipping -= 1
			continue
		if Globals.skipping == 1:
			Globals.wait2 = int(character)
			var waiting_time = Globals.wait1 * pow(10, Globals.wait2) / 1000.0
			await get_tree().create_timer(waiting_time).timeout
			Globals.skipping = 0
			Globals.text_box_content = ""
			continue
		if Globals.skipping == -1:
			var waiting_time = int(character) / 10.0
			await get_tree().create_timer(waiting_time).timeout
			Globals.skipping = 0 
			continue
		if character == "[":
			Globals.text_box_content = ""
			Globals.can_interact = false
			Globals.quit_visible = false
			Globals.text_box_control_visible = false
			Globals.text_box_open = false
			return
		if character == '}':
			Globals.skipping = -1
			continue
		if character == "]":
			Globals.press_to_continue_visible = true
			var choice := await _wait_for_choice()
			Globals.text_box_content = ""
			Globals.press_to_continue_visible = false
			if choice == "leave":
				Globals.text_box_content = ""
				Globals.can_interact = false
				Globals.quit_visible = false
				Globals.text_box_control_visible = false
				Globals.text_box_open = false
				return
			continue
		if character == "|":
			Globals.skipping = 2
			continue
		Globals.text_box_content += character
		await get_tree().create_timer(0.02).timeout
	Globals.quit_visible = true
	while true:
		await get_tree().process_frame
		if Input.is_action_just_pressed("leave"):
			Globals.text_box_content = ""
			Globals.can_interact = true
			Globals.quit_visible = false
			Globals.text_box_control_visible = false
			Globals.text_box_open = false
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
