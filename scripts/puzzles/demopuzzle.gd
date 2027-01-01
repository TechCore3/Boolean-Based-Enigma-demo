extends Node

var lever1
var lever2
var lever3
var is_locked = false

#the current puzzle is  (A && B) ^ C
func _ready():
	Globals.current_puzzle = "demopuzzle"
func _process(_a):
	if not is_locked:
		lever1 = $levers/lever1._check_value()
		lever2 = $levers/lever2._check_value()
		lever3 = $levers/lever3._check_value()
		$and.texture = Globals.and_gate(lever2, lever1)
		if lever1 == null and lever2 == null:
			$xor.texture = Globals.xor_gate(lever3, null)
		else:
			$xor.texture = Globals.xor_gate(lever3, (lever2 && lever1))
		if lever1 != null and lever2  != null and lever3 != null:
			if (lever1 and lever2) != lever3:
				print("here")
				Globals.puzzle_completed = true
				is_locked = true
		
