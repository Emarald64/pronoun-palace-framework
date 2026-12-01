extends CharacterSelector

#var character_loader=load("res://mods/framework/character_loader.gd")
#var icon_scene=load("res://mods/framework/overrides/character_selector_icon.tscn")

func update_character() -> void :
	var id = selected_character
	character_data = CharacterRegistry.get_data(id)
	var character_difficulty = get_character_difficulty(id)
	var is_trans = Globals.is_character_trans(id, character_difficulty)

	prep_character_sprite(is_trans)

	var context = {trans = is_trans}
	if selected_is_unlocked:
		%TitleLabel.text = character_data.get_string("select_title", context)
		%DescriptionLabel.text = character_data.get_string("description", context)
		%SpellSprite.modulate = Color.WHITE
		%InfoSprite.modulate = Color.WHITE
	else:
		%TitleLabel.text = StringManager.get_string("menu/character_select/locked")
		%DescriptionLabel.text = StringManager.get_string("achievements/unlock_%s/unlock" % id, {locked = true})
		%SpellSprite.modulate = Color.BLACK
		%InfoSprite.modulate = Color.BLACK

	wine_stain.visible = id == CHARACTERS.EX
	%NameLabel.text = char_string_or_locked("name", context)
	%SexLabel.text = char_string_or_locked("sex", context)
	%HeightLabel.text = char_string_or_locked("height", context)
	%WeightLabel.text = char_string_or_locked("weight", context)
	%OccupationLabel.text = char_string_or_locked("occupation", context)

	var spell_id:String
	if character_data is CustomCharacterData:
		spell_id=character_data.get_character_spell_id()
	else:
		spell_id = Globals.CHARACTER_SPELLS[id][0]
	var spell_data: SpellData = SpellRegistry.get_data(spell_id)
	var spell: = Spell._instantiate_spell(spell_id)
	if character_difficulty == 10:
		spell.set_curse(Globals.SPELL_CURSES.CURSED)

	%SpellSprite.link_spell(spell)
	%SpellName.text = string_or_locked("name", {curse = "cursed" if character_difficulty == 10 else ""}, spell_data)
	%SpellDescription.text = char_string_or_locked("spell_description")

	%InfoTitle.text = char_string_or_locked("info_title")
	%InfoLabel.text = char_string_or_locked("info")


func instantiate_icons() -> void :
	for id in CharacterRegistry.get_ids():
		var icon: CharacterSelectorIcon = ICON_SCENE.instantiate()
		icon.set_character(id, Globals.is_character_trans(id, get_character_difficulty(id)))
		icons.append(icon)

	var selector_icons: Array[SelectorIcon] = []
	selector_icons.assign(icons)
	icon_selector.set_icons(selector_icons)
	icons_instantiated = true

func get_character_difficulty(character: String) -> int:
	var _character_data=CharacterRegistry.get_data(character)
	if _character_data is CustomCharacterData:
		return _character_data.get_selected_difficulty()
	else:
		return super(character)
