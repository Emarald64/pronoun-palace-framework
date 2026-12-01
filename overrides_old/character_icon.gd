extends CharacterIcon
#var character_loader=load("res://mods/framework/character_loader.gd")

func set_character(id: String, trans: bool = false) -> void :
	var character_data=CharacterRegistry.get_data(id)
	if character_data is CustomCharacterData:
		texture=character_data.get_icon_texture()
		
		var hv_frames=character_data.get_icon_hv_frames()
		hframes=hv_frames.x
		vframes=hv_frames.y
		
		frame_coords=character_data.get_icon_frame_coords()
	else:
		super(id,trans)
