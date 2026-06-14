if global.jumpshift {
	is_on = !is_on
	if is_on {
		sprite_index = spr_ghost
	}
	else {
		sprite_index = spr_ghuck_off
	}
}