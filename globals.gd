extends Node

const LEVER_ON = preload("res://assets/misc/leveron.png")
const LEVER_OFF = preload("res://assets/misc/leveroff.png")
const LEVER_NEUTRAL = preload("res://assets/misc/leverneutral.png")
const BUTTON_OFF = preload("res://assets/logic_gates/button2.png") #also used for neutral compatibility
const BUTTON_ON = preload("res://assets/logic_gates/button1.png")

var is_touching_button = false
var cube_is_picked_up = false
var player_dir: String = "none"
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
	
	
#LOGIC GATE CONSTANTS (theyre like 13 kibibytes total, no issue with loading them all in)
# AND
const AND_ALL_OFF = preload("res://assets/logic_gates/AND_alloff.png")
const AND_ALL_ON = preload("res://assets/logic_gates/AND_allon.png")
const AND_LEFT_OFF = preload("res://assets/logic_gates/AND_leftoff.png")
const AND_LEFT_OFF_RIGHT_ON = preload("res://assets/logic_gates/AND_leftoffrighton.png")
const AND_LEFT_ON = preload("res://assets/logic_gates/AND_lefton.png")
const AND_LEFT_ON_RIGHT_OFF = preload("res://assets/logic_gates/AND_leftonrightoff.png")
const AND_NEUTRAL = preload("res://assets/logic_gates/AND_neutral.png")
const AND_RIGHT_OFF = preload("res://assets/logic_gates/AND_rightoff.png")
const AND_RIGHT_ON = preload("res://assets/logic_gates/AND_righton.png")

# NAND
const NAND_ALL_OFF = preload("res://assets/logic_gates/NAND_alloff.png")
const NAND_ALL_ON = preload("res://assets/logic_gates/NAND_allon.png")
const NAND_LEFT_OFF = preload("res://assets/logic_gates/NAND_leftoff.png")
const NAND_LEFT_OFF_RIGHT_ON = preload("res://assets/logic_gates/NAND_leftoffrighton.png")
const NAND_LEFT_ON = preload("res://assets/logic_gates/NAND_lefton.png")
const NAND_LEFT_ON_RIGHT_OFF = preload("res://assets/logic_gates/NAND_leftonrightoff.png")
const NAND_NEUTRAL = preload("res://assets/logic_gates/NAND_neutral.png")
const NAND_RIGHT_OFF = preload("res://assets/logic_gates/NAND_rightoff.png")
const NAND_RIGHT_ON = preload("res://assets/logic_gates/NAND_righton.png")

# NOR
const NOR_ALL_OFF = preload("res://assets/logic_gates/NOR_alloff.png")
const NOR_ALL_ON = preload("res://assets/logic_gates/NOR_allon.png")
const NOR_LEFT_OFF = preload("res://assets/logic_gates/NOR_leftoff.png")
const NOR_LEFT_OFF_RIGHT_ON = preload("res://assets/logic_gates/NOR_leftoffrighton.png")
const NOR_LEFT_ON = preload("res://assets/logic_gates/NOR_lefton.png")
const NOR_LEFT_ON_RIGHT_OFF = preload("res://assets/logic_gates/NOR_leftonrightoff.png")
const NOR_NEUTRAL = preload("res://assets/logic_gates/NOR_neutral.png")
const NOR_RIGHT_OFF = preload("res://assets/logic_gates/NOR_rightoff.png")
const NOR_RIGHT_ON = preload("res://assets/logic_gates/NOR_righton.png")

# NOT
const NOT_ALL_OFF = preload("res://assets/logic_gates/NOT_alloff.png")
const NOT_ALL_ON = preload("res://assets/logic_gates/NOT_allon.png")
const NOT_NEUTRAL = preload("res://assets/logic_gates/NOT_neutral.png")

# OR
const OR_ALL_OFF = preload("res://assets/logic_gates/OR_alloff.png")
const OR_ALL_ON = preload("res://assets/logic_gates/OR_allon.png")
const OR_LEFT_OFF = preload("res://assets/logic_gates/OR_leftoff.png")
const OR_LEFT_OFF_RIGHT_ON = preload("res://assets/logic_gates/OR_leftoffrighton.png")
const OR_LEFT_ON = preload("res://assets/logic_gates/OR_lefton.png")
const OR_LEFT_ON_RIGHT_OFF = preload("res://assets/logic_gates/OR_leftonrightoff.png")
const OR_NEUTRAL = preload("res://assets/logic_gates/OR_neutral.png")
const OR_RIGHT_OFF = preload("res://assets/logic_gates/OR_rightoff.png")
const OR_RIGHT_ON = preload("res://assets/logic_gates/OR_righton.png")

# XOR
const XOR_ALL_OFF = preload("res://assets/logic_gates/XOR_alloff.png")
const XOR_ALL_ON = preload("res://assets/logic_gates/XOR_allon.png")
const XOR_LEFT_OFF = preload("res://assets/logic_gates/XOR_leftoff.png")
const XOR_LEFT_OFF_RIGHT_ON = preload("res://assets/logic_gates/XOR_leftoffrighton.png")
const XOR_LEFT_ON = preload("res://assets/logic_gates/XOR_lefton.png")
const XOR_LEFT_ON_RIGHT_OFF = preload("res://assets/logic_gates/XOR_leftonrightoff.png")
const XOR_NEUTRAL = preload("res://assets/logic_gates/XOR_neutral.png")
const XOR_RIGHT_OFF = preload("res://assets/logic_gates/XOR_rightoff.png")
const XOR_RIGHT_ON = preload("res://assets/logic_gates/XOR_righton.png")



func and_gate(l: Variant, r: Variant) -> Texture2D:
	match [l, r]:
		[true, true]:   return AND_ALL_ON
		[false, false]: return AND_ALL_OFF
		[true, false]:  return AND_LEFT_ON_RIGHT_OFF
		[false, true]:  return AND_LEFT_OFF_RIGHT_ON
		[true, null]:   return AND_LEFT_ON
		[false, null]:  return AND_LEFT_OFF
		[null, true]:   return AND_RIGHT_ON
		[null, false]:  return AND_RIGHT_OFF
		_:              return AND_NEUTRAL

func nand_gate(l: Variant, r: Variant) -> Texture2D:
	match [l, r]:
		[true, true]:   return NAND_ALL_ON
		[false, false]: return NAND_ALL_OFF
		[true, false]:  return NAND_LEFT_ON_RIGHT_OFF
		[false, true]:  return NAND_LEFT_OFF_RIGHT_ON
		[true, null]:   return NAND_LEFT_ON
		[false, null]:  return NAND_LEFT_OFF
		[null, true]:   return NAND_RIGHT_ON
		[null, false]:  return NAND_RIGHT_OFF
		_:              return NAND_NEUTRAL

func or_gate(l: Variant, r: Variant) -> Texture2D:
	match [l, r]:
		[true, true]:   return OR_ALL_ON
		[false, false]: return OR_ALL_OFF
		[true, false]:  return OR_LEFT_ON_RIGHT_OFF
		[false, true]:  return OR_LEFT_OFF_RIGHT_ON
		[true, null]:   return OR_LEFT_ON
		[false, null]:  return OR_LEFT_OFF
		[null, true]:   return OR_RIGHT_ON
		[null, false]:  return OR_RIGHT_OFF
		_:              return OR_NEUTRAL

func nor_gate(l: Variant, r: Variant) -> Texture2D:
	match [l, r]:
		[true, true]:   return NOR_ALL_ON
		[false, false]: return NOR_ALL_OFF
		[true, false]:  return NOR_LEFT_ON_RIGHT_OFF
		[false, true]:  return NOR_LEFT_OFF_RIGHT_ON
		[true, null]:   return NOR_LEFT_ON
		[false, null]:  return NOR_LEFT_OFF
		[null, true]:   return NOR_RIGHT_ON
		[null, false]:  return NOR_RIGHT_OFF
		_:              return NOR_NEUTRAL

func xor_gate(l: Variant, r: Variant) -> Texture2D:
	match [l, r]:
		[true, true]:   return XOR_ALL_ON
		[false, false]: return XOR_ALL_OFF
		[true, false]:  return XOR_LEFT_ON_RIGHT_OFF
		[false, true]:  return XOR_LEFT_OFF_RIGHT_ON
		[true, null]:   return XOR_LEFT_ON
		[false, null]:  return XOR_LEFT_OFF
		[null, true]:   return XOR_RIGHT_ON
		[null, false]:  return XOR_RIGHT_OFF
		_:              return XOR_NEUTRAL

func not_gate(i: Variant) -> Texture2D:
	match i:
		true:  return NOT_ALL_ON
		false: return NOT_ALL_OFF
		_:     return NOT_NEUTRAL
