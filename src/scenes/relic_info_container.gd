@tool
extends PanelContainer

@onready var hp_stat: HBoxContainer = $"VBoxContainer/MarginContainer/VBoxContainer/HP Stat"
@onready var atk_stat: HBoxContainer = $"VBoxContainer/MarginContainer/VBoxContainer/Atk Stat"
@onready var def_stat: HBoxContainer = $"VBoxContainer/MarginContainer/VBoxContainer/Def Stat"
@onready var spd_stat: HBoxContainer = $"VBoxContainer/MarginContainer/VBoxContainer/Spd Stat"
@onready var crit_rate: HBoxContainer = $"VBoxContainer/MarginContainer/VBoxContainer/Crit Rate"
@onready var crit_dmg: HBoxContainer = $"VBoxContainer/MarginContainer/VBoxContainer/Crit Dmg"
@onready var break_effect: HBoxContainer = $"VBoxContainer/MarginContainer/VBoxContainer/Break Effect"
@onready var outgoing_healing_boost: HBoxContainer = $"VBoxContainer/MarginContainer/VBoxContainer/Outgoing Healing Boost"
@onready var energy_regen_rate: HBoxContainer = $"VBoxContainer/MarginContainer/VBoxContainer/Energy Regen Rate"
@onready var effect_hit_rate: HBoxContainer = $"VBoxContainer/MarginContainer/VBoxContainer/Effect Hit Rate"
@onready var effect_res: HBoxContainer = $"VBoxContainer/MarginContainer/VBoxContainer/Effect RES"
@onready var elation: HBoxContainer = $VBoxContainer/MarginContainer/VBoxContainer/Elation
@onready var physical_dmg_boost: HBoxContainer = $"VBoxContainer/MarginContainer/VBoxContainer/Physical DMG boost"
@onready var fire_dmg_boost: HBoxContainer = $"VBoxContainer/MarginContainer/VBoxContainer/Fire DMG Boost"
@onready var ice_dmg_boost: HBoxContainer = $"VBoxContainer/MarginContainer/VBoxContainer/Ice DMG Boost"
@onready var lightning_dmg_boost: HBoxContainer = $"VBoxContainer/MarginContainer/VBoxContainer/Lightning DMG Boost"
@onready var wind_dmg_boost: HBoxContainer = $"VBoxContainer/MarginContainer/VBoxContainer/Wind DMG Boost"
@onready var quantumn_dmg_boost: HBoxContainer = $"VBoxContainer/MarginContainer/VBoxContainer/Quantumn DMG Boost"
@onready var imaginary_dmg_boost: HBoxContainer = $"VBoxContainer/MarginContainer/VBoxContainer/Imaginary DMG Boost"
