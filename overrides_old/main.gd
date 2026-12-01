#class_name Main
extends "res://source/main.gd"


func has_red_letter_spell():
	for spell in player.get_spells():
		if spell.id in CharacterLoader.custom_spell_upgrades.values() or spell.secret_id in CharacterLoader.custom_spell_upgrades.values():
			return true
	
	return false 

func fill_spell_pool():
	super()
	if has_red_letter_spell():
		remove_spell_from_pool(SPELLS.RED_LETTER)
