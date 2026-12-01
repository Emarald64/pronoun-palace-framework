class_name CustomCharacterData
extends CharacterData

func get_icon_texture(_trans:=true) -> Texture2D:
	return load("res://arte/ui/character_icons.png")


func get_icon_hv_frames(_trans:=true) -> Vector2i:
	return Vector2i(7, 2)


func get_icon_frame_coords(trans:=true) -> Vector2i:
	return Vector2i(Globals.CHARACTER_ORDER.find(id),int(trans))


## only applies to the character selector
func is_trans(difficulty, daily:=false)->bool:
	if difficulty==10:
		return daily or AchievementManager.has_achievement(Globals.CHARACTER_DIFFICULTY_ACHIEVEMENTS[id], 11)
	return difficulty>0


func is_difficulty_unlocked(difficulty)->bool:
	if not id in Achievements.CHARACTER_DIFFICULTY:
		return AchievementManager.has_achievement(Achievements.OVERALL_MAX_DIFFICULTY, difficulty)
	else:
		if not is_character_unlocked():
			return false

		var character_difficulty = Achievements.CHARACTER_DIFFICULTY[id]
		return AchievementManager.has_achievement(character_difficulty, difficulty)


func is_character_unlocked()->bool:
	if id in Achievements.CHARACTER_LOCKING:
		return AchievementManager.has_achievement(Achievements.CHARACTER_LOCKING[id])
	else:
		return true 


func get_character_spell_id()->String:
	return Globals.CHARACTER_SPELLS[id]

func get_selected_difficulty():
	return SaveManager.get_save_data().selected_character_difficulty.get(id,0)
