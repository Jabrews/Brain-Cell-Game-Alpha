extends Node

@onready var lifespan_label : Label = $"../../Content/RightSection/PropetyInfo/MarginContainer/VBoxContainer/AverageLifespan/PanelContainer/Content/AverageLifspanLabel"

func _display(prisoner_card : PrisonerOfferCard) : 
	
	lifespan_label.text = str(prisoner_card.average_lifespan) + ' '
