if activated == true {
	global.battery23 = true;
	audio_play_sound(snd_battery, 1, false);
	instance_destroy()
}