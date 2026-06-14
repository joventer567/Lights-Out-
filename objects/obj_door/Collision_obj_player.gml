if (opened == true) {
	audio_play_sound(snd_door_open, 1, false)
	if (!obj_battery) {
		global.battery_num += 1
	}
	room_goto(RoomHub)
}
