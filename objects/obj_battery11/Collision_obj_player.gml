if activated == true {
	global.battery11 = true;
	instance_destroy()
	audio_play_sound(snd_battery, 1, false);
}
