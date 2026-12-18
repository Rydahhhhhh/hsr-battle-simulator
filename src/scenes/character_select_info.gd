@tool
extends PanelContainer

const SVG_DOWN_ICON = preload("uid://cftfky3kw5vj8")
const SVG_UP_ICON = preload("uid://dro3tmfdgnal3")

@onready var charater_banner_image: TextureRect = $"VBoxContainer/Charater Banner Image"
@onready var lightcone_info: PanelContainer = $"VBoxContainer/Lightcone Info"
@onready var relic_info: PanelContainer = $"VBoxContainer/Relic Info"

@onready var relic_info_visibility_btn: Button = $"HBoxContainer/Relic Info Visibility Button"
@onready var x_button: Button = $"HBoxContainer/X Button"

func toggle_relic_info_visibility(to) -> void:
	if to:
		relic_info_visibility_btn.icon = SVG_UP_ICON
		relic_info.show()
	else:
		relic_info_visibility_btn.icon = SVG_DOWN_ICON
		relic_info.hide()
