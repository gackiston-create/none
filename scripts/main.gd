extends Control

const SAVE_PATH := "user://ordinary_hours_save.json"

var current_scene := "morning"
var traits := {"composure": 0, "openness": 0, "weariness": 0}
var bonds := {"mother": 0, "mara": 0}
var flags: Dictionary = {}
var history: Array = []

var eyebrow: Label
var heading: Label
var prose: RichTextLabel
var choices_box: VBoxContainer
var status_line: Label
var feedback: Label

const STORY := {
	"morning": {
		"date": "TUESDAY · 6:40 AM", "title": "The sound of the radiator",
		"body": "The radiator knocks three times before it settles. Elias is already awake. He has been awake for a while, although there is no particular reason to get up yet.\n\nOn the chair: yesterday's shirt. On the table: an envelope from the electricity company, still unopened. Through the thin wall, the upstairs neighbour moves a chair across the floor.\n\nFor a few minutes, nothing asks anything of him.",
		"choices": [
			{"text": "Get up and make coffee. There is a whole day to get through.", "next": "kitchen", "delta": {"composure": 1}, "flag": "routine"},
			{"text": "Stay in bed and listen to the building waking up.", "next": "kitchen", "delta": {"weariness": 1}, "flag": "stillness"},
			{"text": "Open the electricity envelope before you can change your mind.", "next": "kitchen", "delta": {"openness": 1}, "flag": "opened_bill"}
		]
	},
	"kitchen": {
		"date": "TUESDAY · 7:05 AM", "title": "A message from home",
		"body": "The coffee is too strong. Elias drinks it anyway, standing beside the sink. A postcard leans against the sugar jar. His mother sent it last week: a picture of a seaside town, and four lines about the weather.\n\nAt the bottom, almost as an afterthought, she wrote: 'You haven't come by in a while. Your father would have liked to see you.'\n\nHis father has been dead for eleven months. His mother still speaks of him in the present tense when she is tired.",
		"choices": [
			{"text": "Write a short note promising to visit on Sunday.", "next": "street", "delta": {"mother": 1, "openness": 1}, "flag": "promised_visit"},
			{"text": "Put the postcard away. You will call when there is something to say.", "next": "street", "delta": {"weariness": 1}, "flag": "postcard_away"},
			{"text": "Call her now, even if you are likely to be late.", "next": "street", "delta": {"mother": 2, "composure": -1}, "flag": "called_mother"}
		]
	},
	"street": {
		"date": "TUESDAY · 7:42 AM", "title": "Mara at the corner",
		"body": "The street smells of wet stone and yesterday's coal smoke. At the corner shop, Mara is trying to fold a newspaper under one arm while finding the right coins with the other.\n\nYou worked together at the stationery shop when you were nineteen. She remembers things about you that you no longer remember telling her.\n\n'You look tired,' she says. It is not quite a question.",
		"choices": [
			{"text": "Tell her the truth: you have been sleeping badly.", "next": "office", "delta": {"mara": 2, "openness": 1}, "flag": "told_mara_truth"},
			{"text": "Make a joke and ask how she is doing.", "next": "office", "delta": {"mara": 1, "composure": 1}, "flag": "deflected_mara"},
			{"text": "Say you are fine. You do not want to be late.", "next": "office", "delta": {"weariness": 1}, "flag": "avoided_mara"}
		]
	},
	"office": {
		"date": "TUESDAY · 9:18 AM", "title": "The figures add up",
		"body": "At the municipal accounts office, the numbers behave. They sit in their columns and become totals. Elias has always liked that about them. A mistake can be found. A missing figure has a place where it belongs.\n\nMr. Heller leaves a folder on his desk. 'Could you stay a little later this week? Nothing dramatic. Just a backlog.' He says it as though the answer has already been given.\n\nAcross the room, the clock makes a small, dry sound.",
		"choices": [
			{"text": "Agree. It is easier than explaining why you do not want to.", "next": "evening", "delta": {"composure": 1, "weariness": 1}, "flag": "accepted_overtime"},
			{"text": "Ask which evening, and say you need to check your plans.", "next": "evening", "delta": {"openness": 1}, "flag": "asked_for_time"},
			{"text": "Tell him you cannot. You have let too many evenings disappear here.", "next": "evening", "delta": {"composure": -1, "openness": 2}, "flag": "refused_overtime"}
		]
	},
	"evening": {
		"date": "TUESDAY · 8:36 PM", "title": "The room after work",
		"body": "By evening, the flat has returned to its familiar quiet. Elias takes off his shoes but leaves his coat on. On the table, the electricity envelope is still there. Beside it is a blank sheet of paper.\n\nHe thinks about the day. Not the events, exactly, but the versions of himself that appeared in them: the son, the old friend, the employee. Each one seemed reasonable while it was happening.\n\nThere is a thought he cannot quite finish: perhaps a life is not changed by the decisions that feel important, but by the ones we make without noticing.",
		"choices": [
			{"text": "Write to your mother. Not a promise this time; something honest.", "next": "reflection", "delta": {"mother": 1, "openness": 2}, "flag": "wrote_honestly"},
			{"text": "Put on the radio and let the evening pass without examining it.", "next": "reflection", "delta": {"weariness": -1}, "flag": "let_evening_pass"},
			{"text": "Write down what you wanted to say to Mara, though you may never show her.", "next": "reflection", "delta": {"mara": 1, "openness": 1}, "flag": "wrote_mara"}
		]
	},
	"reflection": {
		"date": "TUESDAY · 11:14 PM", "title": "Before sleep",
		"body": "The page is not full. It does not need to be. Outside, a bus passes with its windows lit, carrying strangers towards homes Elias will never see.\n\nTomorrow will probably look much like today. The office will open. The radiator will knock. Someone will ask him a question and he will decide, in a second, which part of himself to offer.\n\nBut tonight, for a moment, he can see that these small decisions are not separate from his life. They are his life.\n\n[center][i]End of the opening day.[/i][/center]",
		"choices": [{"text": "Save this day and close the book for now.", "next": "end", "delta": {}, "flag": "finished_day"}]
	},
	"end": {
		"date": "THE ORDINARY HOURS · CHAPTER ONE", "title": "A day, not a destiny",
		"body": "You have reached the end of the opening day. Elias has not solved a mystery or changed the world. He has simply moved through one Tuesday, carrying old habits and making a few small choices.\n\nThe next chapter will remember what he did today. His relationships, habits, and private understanding of himself will shape what becomes possible.",
		"choices": []
	}
}

func _ready() -> void:
	_build_interface()
	_render()

func _build_interface() -> void:
	var background := ColorRect.new()
	background.color = Color("#10171b")
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	var outer := MarginContainer.new()
	outer.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	outer.add_theme_constant_override("margin_left", 34)
	outer.add_theme_constant_override("margin_right", 34)
	outer.add_theme_constant_override("margin_top", 24)
	outer.add_theme_constant_override("margin_bottom", 24)
	add_child(outer)

	var page := VBoxContainer.new()
	page.add_theme_constant_override("separation", 16)
	outer.add_child(page)

	var top := HBoxContainer.new()
	page.add_child(top)
	var game_name := Label.new()
	game_name.text = "THE ORDINARY HOURS"
	game_name.add_theme_font_size_override("font_size", 13)
	game_name.add_theme_color_override("font_color", Color("#c8a879"))
	top.add_child(game_name)
	var spacer := Control.new()
	spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	top.add_child(spacer)
	status_line = Label.new()
	status_line.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	status_line.add_theme_font_size_override("font_size", 12)
	status_line.add_theme_color_override("font_color", Color("#8f9a9d"))
	top.add_child(status_line)

	var rule := ColorRect.new()
	rule.color = Color("#39464a")
	rule.custom_minimum_size.y = 1
	page.add_child(rule)

	var content := VBoxContainer.new()
	content.size_flags_vertical = Control.SIZE_EXPAND_FILL
	content.add_theme_constant_override("separation", 14)
	page.add_child(content)

	eyebrow = Label.new()
	eyebrow.add_theme_font_size_override("font_size", 11)
	eyebrow.add_theme_color_override("font_color", Color("#c8a879"))
	content.add_child(eyebrow)

	heading = Label.new()
	heading.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	heading.add_theme_font_size_override("font_size", 31)
	heading.add_theme_color_override("font_color", Color("#eee8dc"))
	content.add_child(heading)

	var divider := ColorRect.new()
	divider.color = Color("#39464a")
	divider.custom_minimum_size.y = 1
	content.add_child(divider)

	prose = RichTextLabel.new()
	prose.bbcode_enabled = true
	prose.fit_content = true
	prose.scroll_active = true
	prose.size_flags_vertical = Control.SIZE_EXPAND_FILL
	prose.add_theme_font_size_override("normal_font_size", 17)
	prose.add_theme_color_override("default_color", Color("#d0d0c8"))
	content.add_child(prose)

	feedback = Label.new()
	feedback.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	feedback.add_theme_font_size_override("font_size", 12)
	feedback.add_theme_color_override("font_color", Color("#c8a879"))
	content.add_child(feedback)

	choices_box = VBoxContainer.new()
	choices_box.add_theme_constant_override("separation", 9)
	page.add_child(choices_box)

	var bottom_rule := ColorRect.new()
	bottom_rule.color = Color("#39464a")
	bottom_rule.custom_minimum_size.y = 1
	page.add_child(bottom_rule)

	var bottom := HBoxContainer.new()
	page.add_child(bottom)
	var hint := Label.new()
	hint.text = "A QUIET STORY ABOUT THE SHAPE OF A LIFE"
	hint.add_theme_font_size_override("font_size", 10)
	hint.add_theme_color_override("font_color", Color("#748185"))
	bottom.add_child(hint)
	var bottom_spacer := Control.new()
	bottom_spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	bottom.add_child(bottom_spacer)
	var save_button := _make_small_button("SAVE")
	save_button.pressed.connect(_save_game)
	bottom.add_child(save_button)
	var load_button := _make_small_button("LOAD")
	load_button.pressed.connect(_load_game)
	bottom.add_child(load_button)
	var restart_button := _make_small_button("RESTART")
	restart_button.pressed.connect(_restart)
	bottom.add_child(restart_button)

func _make_small_button(label_text: String) -> Button:
	var button := Button.new()
	button.text = label_text
	button.add_theme_font_size_override("font_size", 10)
	button.add_theme_color_override("font_color", Color("#c8a879"))
	button.add_theme_color_override("font_hover_color", Color("#fff0d4"))
	button.add_theme_stylebox_override("normal", _flat_style(Color("#202b30"), Color("#39464a")))
	button.add_theme_stylebox_override("hover", _flat_style(Color("#2b393e"), Color("#c8a879")))
	button.add_theme_stylebox_override("pressed", _flat_style(Color("#35464b"), Color("#c8a879")))
	return button

func _flat_style(fill: Color, border: Color) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = fill
	style.border_color = border
	style.set_border_width_all(1)
	style.set_corner_radius_all(4)
	style.content_margin_left = 12
	style.content_margin_right = 12
	style.content_margin_top = 7
	style.content_margin_bottom = 7
	return style

func _render() -> void:
	var entry: Dictionary = STORY.get(current_scene, STORY["morning"])
	eyebrow.text = str(entry["date"])
	heading.text = str(entry["title"])
	prose.text = str(entry["body"])
	status_line.text = "COMPOSURE %d   ·   OPENNESS %d   ·   FATIGUE %d   ·   MOTHER %d   ·   MARA %d" % [
		int(traits["composure"]), int(traits["openness"]), int(traits["weariness"]), int(bonds["mother"]), int(bonds["mara"])
	]
	for child in choices_box.get_children():
		child.queue_free()
	for choice in entry["choices"]:
		var button := Button.new()
		button.text = str(choice["text"])
		button.custom_minimum_size.y = 48
		button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		button.alignment = HORIZONTAL_ALIGNMENT_LEFT
		button.add_theme_font_size_override("font_size", 15)
		button.add_theme_color_override("font_color", Color("#e6dfd2"))
		button.add_theme_color_override("font_hover_color", Color("#ffffff"))
		button.add_theme_stylebox_override("normal", _flat_style(Color("#1a2429"), Color("#344247")))
		button.add_theme_stylebox_override("hover", _flat_style(Color("#29363b"), Color("#c8a879")))
		button.add_theme_stylebox_override("pressed", _flat_style(Color("#34464b"), Color("#c8a879")))
		button.pressed.connect(_choose.bind(choice))
		choices_box.add_child(button)
	if current_scene == "end":
		var continue_label := Label.new()
		continue_label.text = "Your choices have been saved in this session. More days will follow in the next chapter."
		continue_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		continue_label.add_theme_color_override("font_color", Color("#8f9a9d"))
		choices_box.add_child(continue_label)

func _choose(choice: Dictionary) -> void:
	var delta: Dictionary = choice.get("delta", {})
	for key in delta:
		if traits.has(key):
			traits[key] = int(traits[key]) + int(delta[key])
		elif bonds.has(key):
			bonds[key] = int(bonds[key]) + int(delta[key])
	var flag := str(choice.get("flag", ""))
	if not flag.is_empty():
		flags[flag] = true
	history.append("%s: %s" % [current_scene, str(choice["text"])])
	current_scene = str(choice["next"])
	feedback.text = "A small choice, remembered."
	_save_game()
	_render()

func _save_game() -> void:
	var data := {"current_scene": current_scene, "traits": traits, "bonds": bonds, "flags": flags, "history": history}
	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file:
		file.store_string(JSON.stringify(data, "\t"))
		feedback.text = "Saved. The day will be here when you return."
	else:
		feedback.text = "Could not save the game."

func _load_game() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		feedback.text = "There is no saved day yet."
		return
	var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if file == null:
		feedback.text = "The saved day could not be opened."
		return
	var parsed = JSON.parse_string(file.get_as_text())
	if typeof(parsed) != TYPE_DICTIONARY:
		feedback.text = "The saved file is not valid."
		return
	current_scene = str(parsed.get("current_scene", "morning"))
	traits = parsed.get("traits", traits).duplicate(true)
	bonds = parsed.get("bonds", bonds).duplicate(true)
	flags = parsed.get("flags", {}).duplicate(true)
	history = parsed.get("history", []).duplicate()
	feedback.text = "Welcome back. Nothing has moved on without you."
	_render()

func _restart() -> void:
	current_scene = "morning"
	traits = {"composure": 0, "openness": 0, "weariness": 0}
	bonds = {"mother": 0, "mara": 0}
	flags.clear()
	history.clear()
	feedback.text = "A new Tuesday."
	_render()
	_save_game()
