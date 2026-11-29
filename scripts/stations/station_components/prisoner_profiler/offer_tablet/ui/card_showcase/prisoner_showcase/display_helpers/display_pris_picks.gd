extends Node

@onready var prisoner_parents : Array[VBoxContainer] = [
	$"../../Content/RightSection/PrisonerPicks/Control/MarginContainer/Content/Prisoners/PrisonersContainer/MarginContainer/HBoxContainer/Prisoner1", 
	$"../../Content/RightSection/PrisonerPicks/Control/MarginContainer/Content/Prisoners/PrisonersContainer/MarginContainer/HBoxContainer/Prisoner2", 
	$"../../Content/RightSection/PrisonerPicks/Control/MarginContainer/Content/Prisoners/PrisonersContainer/MarginContainer/HBoxContainer/Prisoner3", 
	$"../../Content/RightSection/PrisonerPicks/Control/MarginContainer/Content/Prisoners/PrisonersContainer/MarginContainer/HBoxContainer/Prisoner4"
]

@onready var prisoner_rects : Array[TextureRect] = [
	$"../../Content/RightSection/PrisonerPicks/Control/MarginContainer/Content/Prisoners/PrisonersContainer/MarginContainer/HBoxContainer/Prisoner1/Prisoner1", 
	$"../../Content/RightSection/PrisonerPicks/Control/MarginContainer/Content/Prisoners/PrisonersContainer/MarginContainer/HBoxContainer/Prisoner2/Prisoner1", 
	$"../../Content/RightSection/PrisonerPicks/Control/MarginContainer/Content/Prisoners/PrisonersContainer/MarginContainer/HBoxContainer/Prisoner3/Prisoner1", 
	$"../../Content/RightSection/PrisonerPicks/Control/MarginContainer/Content/Prisoners/PrisonersContainer/MarginContainer/HBoxContainer/Prisoner4/Prisoner1"
]

@onready var pick_symbol_rects: Array[TextureRect] = [
	$"../../Content/RightSection/PrisonerPicks/Control/MarginContainer/Content/Prisoners/PrisonersContainer/MarginContainer/HBoxContainer/Prisoner1/PickSymbol1",
	$"../../Content/RightSection/PrisonerPicks/Control/MarginContainer/Content/Prisoners/PrisonersContainer/MarginContainer/HBoxContainer/Prisoner2/PickSymbol1", 
	$"../../Content/RightSection/PrisonerPicks/Control/MarginContainer/Content/Prisoners/PrisonersContainer/MarginContainer/HBoxContainer/Prisoner3/PickSymbol1", 
	$"../../Content/RightSection/PrisonerPicks/Control/MarginContainer/Content/Prisoners/PrisonersContainer/MarginContainer/HBoxContainer/Prisoner4/PickSymbol1"
]

@onready var in_batch_label: Label = $"../../Content/RightSection/PrisonerPicks/Control/MarginContainer/Content/InBatchLabel"
@onready var pick_label: Label =$"../../Content/RightSection/PrisonerPicks/Control/MarginContainer/Content/PicksLabel"

func _display(prisoner_card: PrisonerOfferCard) -> void:
	if prisoner_card == null:
		push_error("Cannot display a null prisoner card.")
		return

	var batch_count: int = prisoner_card.prisoner_quanity
	var pick_count: int = prisoner_card.prisoner_picks

	in_batch_label.text = "Prisoners In Batch: %d" % batch_count
	pick_label.text = "Available to Pick: %d" % pick_count

	for i in range(prisoner_parents.size()):
		prisoner_parents[i].visible = i < batch_count

		pick_symbol_rects[i].visible = true
		pick_symbol_rects[i].modulate.a = 1.0 if i < pick_count else 0.1
