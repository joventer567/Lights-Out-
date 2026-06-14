var sprite_count = 0;

with (all) {
	
	if (sprite_index == spr_batterydoor) {
		sprite_count += 1
	}
}

if (sprite_count >= 20) && (keyboard_check(ord("S")) or keyboard_check(vk_down)) {
	audio_play_sound(snd_door_open, 1, false)
	room_goto(RoomFinal)
}