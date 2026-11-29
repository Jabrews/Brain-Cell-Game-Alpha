extends Control

@onready var hint_parent : Control = $HintParent
@onready var border_parent : Control = $PanelContainer/BorderParent


func _ready() -> void:
	mouse_entered.connect(_handle_mouse_entered)
	mouse_exited.connect(_handle_mouse_exited)
	focus_entered.connect(_handle_mouse_entered)
	focus_exited.connect(_handle_mouse_exited)

func _handle_mouse_entered() :
	hint_parent.visible = true
	border_parent.visible = true
	
func _handle_mouse_exited() :
	hint_parent.visible = false 
	border_parent.visible = false 
