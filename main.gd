extends Control
## Gallery demo for the Pika Game UI Icons sample pack.
## Click an icon to copy its res:// path to the clipboard.

const ICON_DIR := "res://addons/pika_game_ui_icons/icons-png/"
const ICON_NAMES: Array[String] = [
	"sword", "shield", "potion", "coin", "gem", "key", "heart", "star",
	"lightning", "play", "settings", "check", "close", "sound", "trophy", "lock",
]

var _status: Label


func _ready() -> void:
	var margin := MarginContainer.new()
	margin.set_anchors_preset(Control.PRESET_FULL_RECT)
	for side in ["left", "top", "right", "bottom"]:
		margin.add_theme_constant_override("margin_" + side, 32)
	add_child(margin)

	var vbox := VBoxContainer.new()
	vbox.add_theme_constant_override("separation", 16)
	margin.add_child(vbox)

	var title := Label.new()
	title.text = "Pika Game UI Icons - 16 free sample icons"
	title.add_theme_font_size_override("font_size", 32)
	vbox.add_child(title)

	var hint := Label.new()
	hint.text = "Click an icon to copy its res:// path. Full 64-icon pack: https://ko-fi.com/s/a38d3e0aae"
	vbox.add_child(hint)

	var grid := GridContainer.new()
	grid.columns = 8
	grid.add_theme_constant_override("h_separation", 16)
	grid.add_theme_constant_override("v_separation", 16)
	vbox.add_child(grid)

	for icon_name in ICON_NAMES:
		grid.add_child(_make_icon_cell(icon_name))

	_status = Label.new()
	_status.text = "Ready."
	vbox.add_child(_status)


func _make_icon_cell(icon_name: String) -> VBoxContainer:
	var cell := VBoxContainer.new()

	var button := Button.new()
	button.custom_minimum_size = Vector2(128, 128)
	button.expand_icon = true
	button.tooltip_text = icon_name
	var texture := load(ICON_DIR + icon_name + ".png") as Texture2D
	if texture:
		button.icon = texture
	button.pressed.connect(_on_icon_pressed.bind(icon_name))
	cell.add_child(button)

	var label := Label.new()
	label.text = icon_name
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	cell.add_child(label)

	return cell


func _on_icon_pressed(icon_name: String) -> void:
	var path := ICON_DIR + icon_name + ".png"
	DisplayServer.clipboard_set(path)
	_status.text = "Copied: " + path
