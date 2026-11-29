extends Node

# components
@onready var offer_ui : Control = $"../../../OfferUi"
@onready var hover_preview_cards: Array[Control] = [
	$"../../../OfferUi/Content/OfferBody/CardsParent/PreviewCardsHover/CardHBox/PreviewCardHover1", 
	$"../../../OfferUi/Content/OfferBody/CardsParent/PreviewCardsHover/CardHBox/PreviewCardHover2", 
	$"../../../OfferUi/Content/OfferBody/CardsParent/PreviewCardsHover/CardHBox/PreviewCardHover3",
]

var showing_offer_ui : bool = false

func _ready() -> void:
	_toggle(false)

func _process(_delta: float) -> void:
	if showing_offer_ui : 
		if Input.is_action_just_pressed('back') : 
			_toggle(false)


func _toggle(toggle_value : bool) :
	
	showing_offer_ui = toggle_value
	
	offer_ui.visible = toggle_value	
	
	toggle_display_lock(toggle_value)
	
	if toggle_value  :
		GLPrisonerProfilerComponentsBus.emit_signal('play_sound', 'tablet_open')
	
func toggle_display_lock(toggle_value: bool) -> void:
	
	if toggle_value:
		GLHideUiBus.emit_signal('toggle_hide_ui', true)
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		get_tree().paused = true
		GLPlayerState.emit_signal('lock_player_position', true)
		
		await get_tree().process_frame
		
		var preview_card : AspectRatioContainer = hover_preview_cards[0]
		
		preview_card.grab_focus()

	else:
		GLHideUiBus.emit_signal('toggle_hide_ui', false)
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
		get_tree().paused = false
		GLPlayerState.emit_signal('lock_player_position', false)
		
		GLPrisonerProfilerComponentsBus.emit_signal('toggle_show_tablet_label', true)
