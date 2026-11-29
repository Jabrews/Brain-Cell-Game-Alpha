extends Node

# Components
@onready var stat_defect_rate_labels: Array[Label] = [
	$"../../Content/MiddleSection/DefectRateDisplay/DefectIndividualStats/Strength/Content/HBoxContainer/DeathRatePercantLabel",
	$"../../Content/MiddleSection/DefectRateDisplay/DefectIndividualStats/Intelligence/Content/HBoxContainer/DeathRatePercantLabel",
	$"../../Content/MiddleSection/DefectRateDisplay/DefectIndividualStats/Community/Content/HBoxContainer/DeathRatePercantLabel",
]

@onready var total_defect_rate_label: Label = $"../../Content/MiddleSection/DefectRateDisplay/TotalDefectParent/TotalDefect/Content/TotalDefect/DeathRatePercantLabel"
@onready var total_defect_rate_symbol: TextureRect = $"../../Content/MiddleSection/DefectRateDisplay/TotalDefectParent/TotalDefect/Content/TotalDefect/DefectRateSymbol"

@onready var flash_components: Array[Control] = [
	total_defect_rate_symbol,
	total_defect_rate_label
]

var total_defect_rate_tween: Tween

var original_modulates: Array[Color] = []
var original_scales: Array[Vector2] = []


func _ready() -> void:
	for component in flash_components:
		component.offset_transform_enabled = true
		original_modulates.append(component.modulate)
		original_scales.append(component.offset_transform_scale)


func _display(prisoner_card: PrisonerOfferCard) -> void:
	var stats: Array[PrisonerCardStat] = [
		prisoner_card.strength,
		prisoner_card.intelligence,
		prisoner_card.community
	]

	for index in range(stats.size()):
		var stat := stats[index]
		var rate: int = int(stat.defect_rate) if stat.enabled else 0

		stat_defect_rate_labels[index].text = str(rate) + "%"

	total_defect_rate_label.text = str(prisoner_card.total_defect_rate) + "%"

	_toggle_total_defect_flash(prisoner_card.total_defect_rate > 50)


func _toggle_total_defect_flash(toggle_value: bool) -> void:
	if total_defect_rate_tween:
		total_defect_rate_tween.kill()
		total_defect_rate_tween = null

	# Reset components
	for i in range(flash_components.size()):
		flash_components[i].modulate = original_modulates[i]
		flash_components[i].offset_transform_scale = original_scales[i]

	if not toggle_value:
		return

	total_defect_rate_tween = create_tween()
	total_defect_rate_tween.set_loops()
	total_defect_rate_tween.set_trans(Tween.TRANS_SINE)
	total_defect_rate_tween.set_ease(Tween.EASE_IN_OUT)
	total_defect_rate_tween.set_parallel(true)

	# Flash and enlarge
	for i in range(flash_components.size()):
		var component := flash_components[i]

		total_defect_rate_tween.tween_property(
			component,
			"modulate",
			Color.WHITE,
			0.3
		)

		total_defect_rate_tween.tween_property(
			component,
			"offset_transform_scale",
			original_scales[i] * 1.1,
			0.3
		)

	# Return to original appearance
	total_defect_rate_tween.chain()

	for i in range(flash_components.size()):
		var component := flash_components[i]

		total_defect_rate_tween.tween_property(
			component,
			"modulate",
			original_modulates[i],
			0.3
		)

		total_defect_rate_tween.tween_property(
			component,
			"offset_transform_scale",
			original_scales[i],
			0.3
		)
