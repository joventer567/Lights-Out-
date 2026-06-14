if (keyboard_check(ord("S")) or keyboard_check(vk_down)) {
	global.targetX = x;
	global.targetY = y;
	audio_play_sound(snd_door_open, 1, false)
	room_goto(Room12)
}