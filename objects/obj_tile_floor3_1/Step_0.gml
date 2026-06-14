var sprite_count = 0;

with (all) {
	
	if (sprite_index == spr_batterydoor) {
		sprite_count += 1
	}
}

if (sprite_count >= 12) {
	instance_destroy();
}

if keyboard_check(vk_tab) && keyboard_check(vk_enter) {
	instance_destroy()
}