if global.jumpshift {
	is_on = !is_on
	if is_on {
		audio_play_sound(snd_teleport, 1, false)
		sprite_index = spr_ghuck_on
	}
	else {
		sprite_index = spr_ghuck_off
	}
}