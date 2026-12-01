extends "res://source/autoload/globals.gd"


func is_difficulty_unlocked(difficulty: int, character: String = "") -> bool:
	var character_data=CharacterRegistry.get_data(character)
	if character_data is CustomCharacterData:
		return character_data.is_difficulty_unlocked(difficulty)
	else:
		return super(difficulty,character)


func is_character_unlocked(character: String) -> bool:
	var character_data=CharacterRegistry.get_data(character)
	if character_data is CustomCharacterData:
		return character_data.is_character_unlocked()
	else:
		return super(character)


func is_character_trans(id, difficulty, daily: = false):
	var character_data=CharacterRegistry.get_data(id)
	if character_data is CustomCharacterData:
		return character_data.is_trans(difficulty,daily)
	else:
		return super(id,difficulty,daily)
