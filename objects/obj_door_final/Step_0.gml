var sprite_count = 0;

with (all) {
	
	if (sprite_index == spr_batterydoor) {
		sprite_count += 1
	}
}

if (sprite_count >= 20) {
	sprite_index = spr_yesdoor;
}